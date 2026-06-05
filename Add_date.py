#!/usr/bin/env python

"""

/*******************************************************
 * Copyright 2026 Vintets <programmer@vintets.ru> - All Rights Reserved
 *
 * Unauthorized copying of this file, via any medium is strictly prohibited
 * Proprietary and confidential
 * Written by Vintets <programmer@vintets.ru>, February 2026
 *
 * This file is part of Add_date project.
 * Add_date can not be copied and/or distributed without the express
 * permission of Vintets
*******************************************************/

# for python 3.12.0 and over
"""

__version_info__ = ('1', '0', '0')
__version__ = '.'.join(__version_info__)
__author__ = 'master by Vint'
__title__ = '--- Add_date ---'
__copyright__ = 'Copyright 2026 (c)  bitbucket.org/Vintets'


# import os
from pathlib import Path
import sys

from accessory import add_date_to_file, authorship, check_version, exit_from_program, init_console, logger
import errors as err


def get_transferred_argument() -> str:
    try:
        arg = sys.argv[1]
    except IndexError:
        raise err.ArgumentNotPassedError()  # from None
    return arg


def validate_transferred_argument(arg: str) -> Path:
    file_in = Path(arg)
    if not file_in.exists():
        raise err.FileNotExistError(str(file_in))
    return file_in


def main() -> None:
    arg = get_transferred_argument()
    cur_name = validate_transferred_argument(arg)
    new_name = add_date_to_file(cur_name)
    cur_name.rename(new_name)


if __name__ == '__main__':
    init_console(width=120, hight=50)
    check_version(version=(3, 12, 0))
    # PATH_SCRIPT = Path(__file__).parent
    # os.chdir(PATH_SCRIPT)

    authorship(__author__, __title__, __version__, __copyright__)  # width=_width

    try:
        main()
    except KeyboardInterrupt:
        logger.info('Отмена. Скрипт остановлен.')
        exit_from_program(code=0)
    except (err.ArgumentNotPassedError,
            err.FileNotExistError,
            ) as e:
        logger.error(e)
        err.process_critical_exception()
    except Exception as e:
        logger.critical(e)  # __str__()
        # raise e
        err.process_critical_exception()

    exit_from_program(code=0, close=True)
