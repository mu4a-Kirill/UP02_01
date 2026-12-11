namespace UP02_01_Toys
{
    /// <summary>
    /// Предоставляет общий контекст базы данных для приложения.
    /// </summary>
    public static class Core
    {
        /// <summary>
        /// Контекст подключения к базе данных.
        /// </summary>
        public static Entities context = new Entities();
    }
}
