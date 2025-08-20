// ==========================================
// APP MODULE - Layout and Resource Files
// ==========================================

// app/src/main/res/layout/activity_main.xml
<?xml version="1.0" encoding="utf-8"?>
<androidx.constraintlayout.widget.ConstraintLayout 
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent">

    <FrameLayout
        android:id="@+id/fragment_container"
        android:layout_width="0dp"
        android:layout_height="0dp"
        app:layout_constraintBottom_toBottomOf="parent"
        app:layout_constraintEnd_toEndOf="parent"
        app:layout_constraintStart_toStartOf="parent"
        app:layout_constraintTop_toTopOf="parent" />

</androidx.constraintlayout.widget.ConstraintLayout>

// ==========================================

// app/src/main/res/values/strings.xml
<resources>
    <string name="app_name">File Explorer</string>
    <string name="current_path">Current Path:</string>
    <string name="permission_required">Storage permission required</string>
    <string name="grant_permission">Grant Permission</string>
    <string name="delete_file">Delete</string>
    <string name="open_file">Open</string>
    <string name="confirm_delete">Are you sure you want to delete this file?</string>
    <string name="delete_success">File deleted successfully</string>
    <string name="delete_failed">Failed to delete file</string>
    <string name="no_files">No files found</string>
    <string name="folder">Folder</string>
    <string name="file">File</string>
    <string name="back">Back</string>
    <string name="refresh">Refresh</string>
</resources>

// ==========================================

// app/src/main/res/values/colors.xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="purple_200">#FFBB86FC</color>
    <color name="purple_500">#FF6200EE</color>
    <color name="purple_700">#FF3700B3</color>
    <color name="teal_200">#FF03DAC5</color>
    <color name="teal_700">#FF018786</color>
    <color name="black">#FF000000</color>
    <color name="white">#FFFFFFFF</color>
    <color name="folder_color">#FF2196F3</color>
    <color name="file_color">#FF757575</color>
    <color name="divider_color">#FFE0E0E0</color>
</resources>

// ==========================================

// app/src/main/res/values/themes.xml
<?xml version="1.0" encoding="utf-8"?>
<resources xmlns:tools="http://schemas.android.com/tools">
    <!-- Base application theme. -->
    <style name="Theme.FileExplorer" parent="Theme.Material3.DayNight">
        <!-- Primary brand color. -->
        <item name="colorPrimary">@color/purple_500</item>
        <item name="colorPrimaryVariant">@color/purple_700</item>
        <item name="colorOnPrimary">@color/white</item>
        <!-- Secondary brand color. -->
        <item name="colorSecondary">@color/teal_200</item>
        <item name="colorSecondaryVariant">@color/teal_700</item>
        <item name="colorOnSecondary">@color/black</item>
        <!-- Status bar color. -->
        <item name="android:statusBarColor" tools:targetApi="l">?attr/colorPrimaryVariant</item>
        <!-- Customize your theme here. -->
    </style>
</resources>

// FEATURE-BROWSER MODULE - Layouts and Resources
// ==========================================

// feature-browser/src/main/res/layout/item_breadcrumb.xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools"
    android:layout_width="wrap_content"
    android:layout_height="wrap_content"
    android:orientation="horizontal"
    android:gravity="center_vertical">

    <TextView
        android:id="@+id/breadcrumbText"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:padding="8dp"
        android:textSize="14sp"
        android:textColor="?android:attr/textColorPrimary"
        android:background="?android:attr/selectableItemBackground"
        tools:text="Documents" />

    <TextView
        android:id="@+id/breadcrumbSeparator"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text=" / "
        android:textSize="14sp"
        android:textColor="?android:attr/textColorSecondary"
        android:paddingStart="4dp"
        android:paddingEnd="4dp" />

</LinearLayout>

// ==========================================

// feature-browser/src/main/res/layout/fragment_browser.xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    xmlns:tools="http://schemas.android.com/tools"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical">

    <!-- Toolbar -->
    <com.google.android.material.appbar.AppBarLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content">

        <com.google.android.material.appbar.MaterialToolbar
            android:id="@+id/toolbar"
            android:layout_width="match_parent"
            android:layout_height="?attr/actionBarSize"
            app:title="@string/file_explorer"
            app:navigationIcon="@drawable/ic_arrow_back" />

    </com.google.android.material.appbar.AppBarLayout>

    <!-- Breadcrumb navigation -->
    <androidx.recyclerview.widget.RecyclerView
        android:id="@+id/breadcrumbRecyclerView"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:paddingStart="16dp"
        android:paddingEnd="16dp"
        android:paddingTop="8dp"
        android:paddingBottom="8dp"
        android:background="?android:attr/colorBackground"
        android:elevation="2dp"
        tools:listitem="@layout/item_breadcrumb" />

    <!-- Main content area -->
    <FrameLayout
        android:layout_width="match_parent"
        android:layout_height="0dp"
        android:layout_weight="1">

        <!-- File list -->
        <androidx.recyclerview.widget.RecyclerView
            android:id="@+id/filesRecyclerView"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:paddingTop="8dp"
            android:clipToPadding="false"
            tools:listitem="@layout/item_file" />

        <!-- Loading indicator -->
        <ProgressBar
            android:id="@+id/progressBar"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_gravity="center"
            android:visibility="gone"
            tools:visibility="visible" />

        <!-- Empty state -->
        <LinearLayout
            android:id="@+id/emptyState"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:orientation="vertical"
            android:gravity="center"
            android:visibility="gone"
            tools:visibility="visible">

            <ImageView
                android:layout_width="64dp"
                android:layout_height="64dp"
                android:src="@drawable/ic_folder_open"
                android:alpha="0.3"
                android:layout_marginBottom="16dp" />

            <TextView
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="@string/empty_folder"
                android:textSize="16sp"
                android:textColor="?android:attr/textColorSecondary" />

        </LinearLayout>

        <!-- Error state -->
        <LinearLayout
            android:id="@+id/errorState"
            android:layout_width="match_parent"
            android:layout_height="match_parent"
            android:orientation="vertical"
            android:gravity="center"
            android:visibility="gone"
            android:padding="32dp">

            <ImageView
                android:layout_width="64dp"
                android:layout_height="64dp"
                android:src="@drawable/ic_error"
                android:alpha="0.3"
                android:layout_marginBottom="16dp" />

            <TextView
                android:id="@+id/errorMessage"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:textSize="16sp"
                android:textColor="?android:attr/textColorSecondary"
                android:textAlignment="center"
                android:gravity="center"
                tools:text="Failed to load directory" />

            <com.google.android.material.button.MaterialButton
                android:id="@+id/retryButton"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:text="@string/retry"
                android:layout_marginTop="16dp"
                style="@style/Widget.Material3.Button.OutlinedButton" />

        </LinearLayout>

    </FrameLayout>

</LinearLayout>

// ==========================================

// feature-browser/src/main/res/values/strings.xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="file_explorer">File Explorer</string>
    <string name="empty_folder">This folder is empty</string>
    <string name="retry">Retry</string>
    <string name="delete_file">Delete File</string>
    <string name="delete_folder">Delete Folder</string>
    <string name="delete_confirmation">Are you sure you want to delete this item?</string>
    <string name="delete_success">Item deleted successfully</string>
    <string name="delete_failed">Failed to delete item</string>
    <string name="open_file_failed">Unable to open file</string>
    <string name="loading">Loading...</string>
    <string name="error_loading_directory">Error loading directory</string>
    <string name="permission_denied">Permission denied</string>
    <string name="directory_not_found">Directory not found</string>
</resources>