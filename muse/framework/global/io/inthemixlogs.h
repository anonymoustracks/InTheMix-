/*
 * InTheMix by Anonymous Tracks
 *
 * Where the log files and crash dumps are kept: a folder named after the
 * program, so that people (and the bug-report form) can find it by name.
 *   Windows: %LOCALAPPDATA%\InTheMix\logs
 *   macOS:   ~/Library/Application Support/InTheMix/logs
 *   Linux:   ~/.local/share/InTheMix/logs
 * Settings, library and the other data keep their own, unchanged folders.
 */
#pragma once

#include <QStandardPaths>
#include <QString>

#include "global/io/path.h"

namespace muse::io {
inline path_t inTheMixLogsPath()
{
    return path_t(QStandardPaths::writableLocation(QStandardPaths::GenericDataLocation) + QStringLiteral("/InTheMix/logs"));
}
}
