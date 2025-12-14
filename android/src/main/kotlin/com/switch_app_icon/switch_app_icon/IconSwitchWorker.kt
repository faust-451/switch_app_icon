//class IconSwitchWorker(context: Context, params: WorkerParameters) :
//    Worker(context, params) {
//
//    override fun doWork(): Result {
//        val calendar = Calendar.getInstance()
//        val day = calendar.get(Calendar.DAY_OF_MONTH)
//        val month = calendar.get(Calendar.MONTH)
//
//        if (day == 25 && month == Calendar.DECEMBER) {
//            enableComponent(applicationContext, MainActivity_Christmas::class.java)
//            disableComponent(applicationContext, MainActivity::class.java)
//        } else {
//            enableComponent(applicationContext, MainActivity::class.java)
//            disableComponent(applicationContext, MainActivity_Christmas::class.java)
//        }
//
//        scheduleDailyMidnightCheck(applicationContext) //midnight scheduling function
//        return Result.success()
//    }
//}