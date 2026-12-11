namespace UP02_01_Bike
{
    /// <summary>
    /// Создаёт подключения к базе данных приложения.
    /// </summary>
    public static class AppDb
    {
        /// <summary>
        /// Создаёт новый контекст Entity Framework.
        /// </summary>
        /// <returns>Новый экземпляр контекста базы данных.</returns>
        public static Entities CreateContext()
        {
            return new Entities();
        }
    }
}