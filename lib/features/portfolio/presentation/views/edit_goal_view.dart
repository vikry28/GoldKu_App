import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../dashboard/domain/entities/gold_investment.dart';
import '../viewmodels/goals_viewmodel.dart';

class EditGoalView extends ConsumerStatefulWidget {
  final GoldGoal goal;
  const EditGoalView({super.key, required this.goal});

  @override
  ConsumerState<EditGoalView> createState() => _EditGoalViewState();
}

class _EditGoalViewState extends ConsumerState<EditGoalView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _targetGramController;
  late String _selectedCategory;
  DateTime? _selectedDate;

  final List<String> _categoriesIndo = [
    'Pendidikan',
    'Umrah',
    'Menikah',
    'Rumah',
    'Kendaraan',
    'Tabungan',
    'Lainnya',
  ];

  final List<String> _categoriesEn = [
    'Education',
    'Umrah',
    'Marriage',
    'Home',
    'Vehicle',
    'Savings',
    'Others',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.goal.title);
    _descriptionController = TextEditingController(
      text: widget.goal.description ?? '',
    );
    _targetGramController = TextEditingController(
      text: widget.goal.targetGram.toString(),
    );
    _selectedCategory = widget.goal.category;
    _selectedDate = widget.goal.targetDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _targetGramController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final targetGram = double.tryParse(_targetGramController.text) ?? 0;
    if (targetGram <= 0) return;

    await ref
        .read(goalsViewModelProvider.notifier)
        .updateGoal(
          id: widget.goal.id,
          title: _titleController.text,
          description: _descriptionController.text.isEmpty
              ? null
              : _descriptionController.text,
          targetGram: targetGram,
          currentGram: widget.goal.currentGram,
          category: _selectedCategory,
          targetDate: _selectedDate,
        );

    if (mounted) {
      final state = ref.read(goalsViewModelProvider);
      final l10n = AppLocalizations.of(context)!;
      if (!state.hasError) {
        context.pop(); // Pop back to Detail
        AppToast.show(context, l10n.goalUpdated, isSuccess: true);
      } else {
        AppToast.show(context, 'Gagal: ${state.error}', isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(goalsViewModelProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.editGoalTitle,
        showBackButton: true,
        isDark: isDark,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Localizations.localeOf(context).languageCode == 'id'
                    ? "Sesuaikan target investasi Anda"
                    : "Adjust your investment goal",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 24.h),

              // Category Selector
              SizedBox(
                height: 45.h,
                child: Builder(
                  builder: (context) {
                    final cats =
                        Localizations.localeOf(context).languageCode == 'id'
                        ? _categoriesIndo
                        : _categoriesEn;
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cats.length,
                      itemBuilder: (context, index) {
                        final cat = cats[index];
                        final isSelected =
                            _selectedCategory == _categoriesIndo[index];

                        return GestureDetector(
                          onTap: () => setState(
                            () => _selectedCategory = _categoriesIndo[index],
                          ),
                          child: Container(
                            margin: EdgeInsets.only(right: 12.w),
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFC5A352)
                                  : (isDark
                                        ? AppColors.surfaceDark
                                        : Colors.white),
                              borderRadius: BorderRadius.circular(25.r),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFC5A352)
                                    : Colors.grey.withValues(alpha: 0.2),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              cat,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : (isDark
                                          ? Colors.white70
                                          : Colors.black87),
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 32.h),

              _buildFieldLabel(l10n.goalName, isDark),
              TextFormField(
                controller: _titleController,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: _buildInputDecoration(
                  l10n.language == 'id'
                      ? "Misal: Dana Haji 2030"
                      : "e.g., Haji Fund 2030",
                  isDark,
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? l10n.requiredField : null,
              ),
              SizedBox(height: 24.h),

              _buildFieldLabel(l10n.goalTargetGram, isDark),
              TextFormField(
                controller: _targetGramController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: _buildInputDecoration("Misal: 50.5", isDark),
                validator: (v) {
                  if (v == null || v.isEmpty) return l10n.requiredField;
                  if (double.tryParse(v) == null) return l10n.invalidAmount;
                  return null;
                },
              ),
              SizedBox(height: 24.h),

              _buildFieldLabel(l10n.goalDescription, isDark),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: _buildInputDecoration(
                  l10n.language == 'id'
                      ? "Tulis rencana detail Anda di sini..."
                      : "Write your detailed plan here...",
                  isDark,
                ),
              ),
              SizedBox(height: 24.h),

              _buildFieldLabel(l10n.goalTargetDate, isDark),
              GestureDetector(
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate:
                        _selectedDate ??
                        DateTime.now().add(const Duration(days: 365)),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(
                      const Duration(days: 365 * 100),
                    ),
                    builder: (context, child) {
                      return Theme(
                        data: isDark ? ThemeData.dark() : ThemeData.light(),
                        child: child!,
                      );
                    },
                  );
                  if (date != null) setState(() => _selectedDate = date);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedDate == null
                            ? (l10n.language == 'id'
                                  ? "Pilih Tanggal Target"
                                  : "Select Target Date")
                            : DateFormat(
                                'dd MMMM yyyy',
                                Localizations.localeOf(context).languageCode,
                              ).format(_selectedDate!),
                        style: TextStyle(
                          color: _selectedDate == null
                              ? Colors.grey
                              : (isDark ? Colors.white : Colors.black),
                        ),
                      ),
                      HugeIcon(
                        icon: HugeIcons.strokeRoundedCalendar03,
                        color: const Color(0xFFC5A352),
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 48.h),

              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: state.isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC5A352),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: state.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          l10n.saveGoal,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label, bool isDark) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white70 : Colors.black54,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey, fontSize: 13.sp),
      filled: true,
      fillColor: isDark ? AppColors.surfaceDark : Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: const BorderSide(color: Color(0xFFC5A352)),
      ),
    );
  }
}
