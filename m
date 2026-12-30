Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624544;
	b=0q8MkDsQwxJsmvQ2m0L3SZJo7Krlt2vQlATr90KhZIysX/b+8P/P3zSIUhVunV3O2wXd
	 4J8IT4rcBAcQQ3C+F/EIhPl0Qe8blVOR/j9IVjcumKOHy9Agd0fwjLipBfHPOvys1HDIQ
	 zExk2u4/3nbHyNglnl0UaxY29B9p2PvO/tw2WzWvwVRFKJZUUVgZY8i5yEmSY0S0uehZj
	 IRTjsia+hAbPS3D9rZOhp+obvKSuOHWm8EY+EjuGOZLr8JWegAQKRPOgohkwLaVy0OVyw
	 sEgqqlsHlu2huRKOgO9zMZByJcdfq+LvDo39Nbcva2yChR5w4aqW7JbIZlno/YgiuXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
	b=czvakSGJHvSrMLQVLqPN5TEtvvCDAmK/hm/p/iGOHVHTLOCxdqCWaHY53cRD2xh4QHnG
	 t2TNnpHz/B7YjQHel5n5uHOY61SUReckJeQIPAATkG9V6cARs2Yqyuipe2Qjz2n9Raxh6
	 5F3jcRgC6Jv801kAx6oNqCKHUNmaEQjkJCFkbzAxinCne5ciOrll05zYvFQ7kza1ItIuI
	 cgYi7FFCXq0//VHNbwnz0PRiZTFKKMZaJ4pplmlQ8RSzREIoDPwJgLDBRcumqGjfjUNQ/
	 I2VriAH/PvVqXcK11ttvbl+JhZ4lSW+x8aeG6PtDOOYrh4ktJ1twqeHdLjQDQiGZyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8E5606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3944329a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624543; x=1799229343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=WoJK5L2EQkYTTlpAXSa3lHOO2WOHBlsrFFumS0pbzya9rPZvpYQ1AXMRwcy9AnlE7t
         a4DNqWCDqzAaHRlurYIin+yQclM/7ygujlvjsyMwojtrnS4ge/2dug79sv1LAb4g72qt
         7Sgu72Iyf5plMdt9WnwJQ5BdK2fEN3w6zkPitovPC+ZfwguqoZWhAKDdfs16uDTGwlPR
         hVcMzmcHHF6iTxSzB/gZlzRm613UKyDrQhwPdbPQvcNDSO3uIUkUFU4FJUXdQjucqFF2
         uI1IGori33Fn5ENEPZf478qBFFSr6yNCjLyCpN8rIl9ZBZ23mbs8M5rz3Na2t53HghPv
         JPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624543; x=1799229343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=f+Nv344i2653U+BZzYu8eXDTz4YrZDx8MBjdVyf4vqQlnSMp8jKy3S0zW8IVb1axuZ
         S9k+Itt9h8ni6RwsAz7R354d1gyAT/I66W4/t5VHyPGOdlCumXAQblFHejXP55gu98AT
         t5WJ2+L3yBF12/reTOd3jRAVefxuMXdeubQy6RzW9REhpxL/fDteRJUvJlMPFKYbi4YZ
         +de0Be/rwVCxD0/g7ABGG431x14R6VBMNa1jVGOb7x3aqRmUq5ivbO/sOcFMhy9WWblM
         MFmg67FJxdHJTBEAs4c10s5JkF4B26fAbsMS/rNKQ+x348M7OeWnNU9un3B4EBDt2179
         nB5A==
X-Forwarded-Encrypted: i=1; AL+hErGWQSjGsTmrnsSmINZfRLE800OP5lovZf1aE9iJC4Tu8KPj8MHY8jfjdZv9RFO3YCidNBYYwYE4WeZW@vger.kernel.org
X-Gm-Message-State: AB4q+uFUDdcJ/UG2lTf+3FM36wBANu7AZ38K1f8C0Ri6wwiYsrCxd7SF
	B6XvNN5Vc0BoMIVNxfGRTsFxJQ/KcUMrLvCTE/lTf2tHVzFlV/PvNwZPDBjOqg==
X-Gm-Gg: AZFdTZefxCUKrTUSKvTfY7QEPulZOQdN8LNa1AvgDGvh1a4WioGuK5pcaTiqwGdOcAp
	3MLH77thWBLdDngq0VwWUTzQNKjcVbTv5z8PfXXZ9jKH1QiWXv8d/miGbO4MobrTH1ng2aXytb9
	650LzQhL1/lfJSfkHETpCBkGXQP9NGKtj8slS/4aRH+jAJmwMFXuOdIstXKWBVYnEWb3SWpkRf3
	xuSFT1mJN0IIWlJLwO+M9FmzuhpTROXG54SMDk2ZVTGt/fSOp8YP+cqrvSjVYDfWhj26WJffZx7
	lgAvp+61TTFS//I0o7x5J9TcwtYCG6YaRBAuF+MWVZ4M4pO5Fi0/G5QfMldtOPAEu0kSR64Rify
	MQY/lBJ4N0H0MZa5fr5K/dht85ltuPt0bYtGcOaMgR8dWgOL1+C75b1D4vDcbnvARGVYw6SudhA
	jCMYwEDX/3qYeAZczgTmcEnQXhLsjA4cvm7SMZqUvLLSnr9E6fb/baQ6PlB9Ob1RPIVJEG5gDKi
	h0EZZQmc2qV3MMH1TgZ1LyylvEyIhQ+kyPMX+8kQbHFbQfVED83qB3BmUVsUOlodB0UaFF4cmUb
	i9pnfILscgKUTRaXiUkVVgqt2hiWGRruDmTWy/bwRK9Ez/OtqjiN+igwkbI89Kjx1Avp4dFI7E+
	hRdZ2nC0JY1VdJw4R6nJYi4b/l01l3JRRKXA0tJdHBPDhHr4=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22670876637.60.1798624543488;
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 0/2] Input: Add Nuvoton MA35D1 keypad controller support
Date: Wed, 30 Dec 2026 17:55:35 +0800
Message-ID: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Dmitry,

This series adds Device Tree bindings and an input driver for
the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns,
hardware key scanning, programmable debounce, and interrupts
for key press and release events.

The driver manages the peripheral clock during device open,
close, and system suspend and resume.

This revision addresses the review comments from Dmitry Torokhov
and adds support for the optional reset control described in the
Device Tree binding.

Thanks to Dmitry Torokhov for the review and Conor Dooley for
the DT binding acknowledgement.

Changes in v3:
  - Fix the stray space before the tabs in the Makefile.
  - Document why the running flag is needed when clock
    enable fails during resume.
  - Remove the redundant running check from the enable path.
  - Drop ma35d1_keypad_release_keys() and rely on the input
    core for key release handling.
  - Use for_each_set_bit() to iterate over pending key events.
  - Use devm_kzalloc_obj() to allocate the private data.
  - Acquire and deassert the optional reset control using
    devm_reset_control_get_optional_exclusive_deasserted().
  - Clarify the scan timing and debounce intervals.
  - Collect Conor Dooley's Acked-by for the DT binding.

Changes in v2:
  - Add optional resets and reference input.yaml.
  - Fix interrupt, clock, and keymap formatting.
  - Use guard(mutex) in suspend and resume callbacks.
  - Rename error variables from ret to error and explicitly
    return 0 on successful resume.
  - Remove the unnecessary linux/mod_devicetable.h include.

Link to v2:
https://lore.kernel.org/all/20261113084852.32727-1-fyhsueh4linux@gmail.com/

Link to v1:
https://lore.kernel.org/all/20261110111419.89535-1-fyhsueh4linux@gmail.com/

Thanks,
Feng-Yi

Feng-Yi Hsueh (2):
  dt-bindings: input: Add Nuvoton MA35D1 keypad controller
  Input: keyboard: Add Nuvoton MA35D1 keypad driver

 .../bindings/input/nuvoton,ma35d1-keypad.yaml |  75 ++++
 drivers/input/keyboard/Kconfig                |  11 +
 drivers/input/keyboard/Makefile               |   1 +
 drivers/input/keyboard/ma35d1_keypad.c        | 391 ++++++++++++++++++
 4 files changed, 478 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
 create mode 100644 drivers/input/keyboard/ma35d1_keypad.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

