Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267972;
	b=3fCgd+gXRWEwHp3RakROfzaLC58v4Qg7Qjg9Lsx7xoy5NPR4yiwiIx6xerfDol6Gu6jv
	 8RGfCduXca+adJ3/8lcK7irabbsOmPXzP8JUMP+RKD+GPs54rmHk4fAMOzBh6f4dt0CTD
	 iM06WDLXWzA+v0G1BfS7q2jg86l9vqpZEHWZJoqxZd8o52gTqXDzM8O4eHuira/XCxlrF
	 6A3TmBW27HEhCk/ARzSPpsZjafMgLn/pyObcimTBnX73Pdk8e8U+VmTasWRhtrcBjBmx0
	 KuzrLwky4SS3+D/bCNJumKe93Ym3CSIv4+cJOCaroYqsL/knNadqNdmhGU3B9YA76Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
	b=PpuAoihq3hGoJjBM1QQejkTYgXVNj7Jr1xYcXbxIYab8sCBt/Dpxxu3Vmj9yNHrg1w1B
	 MIs/9QaN1ljDCAiRPmO7YviEA+JdNdL5qDU67mmrjc3gmx7jcqfmXjox1M7OEN77yS51k
	 aZrPDjySI4Dqn1TDSE9oLAL86xAwpOV89V4HnBJaTTHpDzK8rRfyz4m0s4dUxL26zdnHy
	 rfboU+vL3wTWnMRcDpt3fbewzUMOL3c1vuILpo72+J5RQkIHgWxi1jPNaTiytiiGfl0aD
	 krU88XHUj73eMCBH5885B2NjL6k8i1L3M0Vh/wEOqk5hBVvYNi88hwT8fSWSpPhA9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBNv5bI7;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312B5606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBNv5bI7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2779384f8f.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267970; x=1797872770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
        b=XBNv5bI7vn497SyqCyFcTp62HJwDi0UBpkOmtm0qOsmoC87XoBYukez0dSrXvWZtd8
         /9Siatl21y1JJ24w9R/T6M536kkNQLxBbEz9rxDs5eqdQvQTKUr1UWueD0V/S5Ng02ql
         9osTgEC2NGT93QJDNiWptDFxoyqbj6gX7tttaNrl7HoAY1ZB2/MmlYvW3vTj1WFazMqa
         HDJStZcraDSMXWAzxgDH0Zxj8AQB9Ik+ajPXhpmBRFpxj8BwOLbOMbKt3S16HkoaVaV9
         OkPromJP32IR85VPupHFkpuJdslac/XPMI3aBfqG8ngg3v+YFh4AnVfaNgZZO4AsZLtu
         zyvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267970; x=1797872770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
        b=MokHXebAniI9eXyLTSesGsBRuuxFmnu0isJZ7zzx2+dbzBx/ut5hUZi7cmT3t0u6gi
         P8PV5uyV6q2pqfovlgGM9EgTRCSFrwS0UB7qJbU2x4c7eVyvgEadmrIPfEyqvG9ANoRs
         II3xtbntuarunvAALTS1a2P66TrTNqH5pOYTYCM7d9WtO/L3YdfkdMIHN1U16W5VNgJp
         DsUCDqqY7IXJVZj3UPfa0a9urlwcm8ViYVJEzAScXGe29EvA06pSyY7yuK4Xj4Dm1SSw
         z0J1elFlwZ5yQkqEoSwSw8nFVoKR2POnDbX9tI7n2u+gCnT5o2ToJ4MzQrHGVjyj3ZQr
         0D0A==
X-Forwarded-Encrypted: i=1; AL+hErEZbt30XVFc9WiPHik+APR5RzHzToKlzG4VsdTKf/LFvqLHfDHiJff1n4GZhV5Oap5K9HmQQHGsioCl@vger.kernel.org
X-Gm-Message-State: APuU4Z86ChH/SsUIOry4n6Rwtx9XlCFgEEMkiivmFb/6Cugin5yXTGYu
	Md3mlUD6NqCrc0PReWYelaxqBTzNqUOHNBaB6LXDhL0AR28WEmh64tU=
X-Gm-Gg: AZFdTZfxVWZeu2y5dMEo8RSYTofLzKyRGF7iWAl+rueVV00C1e26W+QllKe3DDCK+ml
	wwA+dUozWXrszWoFxviSWbsIeg66rCR+SsKNIz+8vQ/RiRY9zwlF8OSd/pIK5NE9Wit4az/Q7TD
	MaFEY7/SUtFlaKejtlJQNoOL+Z4X9NGwNbY8Xy/nj+hpDxoqpXL4kaZZzdoPbVvWm+L9Y4o9/Mk
	GIQdPkHMv42teVhotInG/xY1qaOgFEllaTAci1R7cqvd/aMAVoEM5WEzbTX/ayYoPmzVQNeTDlF
	PeT43KN5Q6d+8EjHoqX7ppYiTIzps0dZFyxnJQL3ITR0YNjPfFiGvJZ5j+aN9o2fYmQVVUuUudo
	/t4POdIB6rcbvSr28k6KQlGZiqJXCT+SqttACBuZPZ3Xnna/D7QW3YQH8qLQZ/ODS9GEj3GGWA4
	W7c6uMm0+RK/uktISHesWPV+ATbvPpdquWCvBh2A8I3EYSgnyigrvpUDCjhPl0T1wkG4SoBhCr5
	JT/f/En32A/05IpLRTYdQ66ZLZjQvufZ6vDudMukuX9Q4eUfITUQBSQYPwhpM1Wjoj1YMXDH6gS
	tCE/KEXuG6DpX9lST+ql0ui8kyMnMYWNQK46ZhB4PKz8Iyox9ANlSsbRg7a0yA/GpI6G+yjJ
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr131756735e9.28.1797267970374;
        Mon, 14 Dec 2026 09:06:10 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:09 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/5] gpio: fxl6408: Fix regmap ranges/bursts and add PI4IOE5V6408, reset, bias, and IRQ support
Date: Mon, 14 Dec 2026 18:05:58 +0100
Message-ID: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes regmap range, burst-transfer, and cache-init issues in
gpio-fxl6408 and extends the binding and driver to cover its pin- and
register-compatible second source (Diodes Incorporated PI4IOE5V6408) as
well as the hardware features omitted from the initial minimal driver:

- Patch 1 fixes rd_range/wr_range exposing reserved even register 0x04
  (and omitting readable 0x07), disables unsupported I2C burst transfers
  via use_single_read/use_single_write, and drops num_reg_defaults_raw
  so regcache_hw_init() does not raw-read reserved/clear-on-read
  registers or snapshot pre-cleared values as hardware defaults.
- Patch 2 splits fcs,fxl6408 out of trivial-gpio.yaml into a dedicated
  schema documenting reset-gpios, vcc/vddio supplies, and interrupt
  controller properties, and adds the diodes,pi4ioe5v6408 compatible
  with fallback to fcs,fxl6408.
- Patch 3 adds optional vcc/vddio regulator enablement and reset-gpios
  handling during probe.
- Patch 4 implements pull-up, pull-down, and bias-disable pin
  configuration via gpio-regmap's .set_config hook.
- Patch 5 adds rising/falling edge interrupt controller and PM
  suspend/resume support using an immutable irq_chip and gpio-regmap.

Hardware-tested on a Diodes Incorporated PI4IOE5V6408 (I2C register
access, reset-gpios, pull-up/pull-down/bias-disable configuration,
push-pull output, input status, rising/falling edge interrupts, and
suspend/resume).

Changes in v2:
- Patch 1: Drop num_reg_defaults_raw (priming OUTPUT in probe) to avoid
  raw reads of reserved/precious registers in regcache_hw_init() and
  ensure OUTPUT_HIGH_Z is always synced on resume even if already 0 at
  probe time.
- Patch 2: Drop redundant "#interrupt-cells" dependency enforced by core
  schema and pick "^.+-hog(-[0-9]+)?$" for hog patternProperties to
  align with dtschema's schemas/gpio/gpio-hog.yaml.
- Patch 4: Initialize both enable and pullup to 0 at declaration in
  fxl6408_gpio_set_config() to simplify switch arms.
- Patch 5: Replace regmap-irq with a dedicated immutable irq_chip so
  INPUT_DEFAULT_STATE is updated while masked and INT_STS is cleared
  before unmasking without dropping pending interrupts on other active
  lines; drain INT_STS in a loop in fxl6408_irq_thread(); add
  fxl6408_suspend() and harden fxl6408_resume() against RST_INT IRQ
  storms and transient INT_STS latches; include <linux/device/devres.h>
  (and explicit IWYU headers) instead of <linux/slab.h>.

Gianfranco Mariotti (5):
  gpio: fxl6408: Fix reserved register access and disable burst
    transfers
  dt-bindings: gpio: Split fcs,fxl6408 from trivial-gpio and add
    diodes,pi4ioe5v6408
  gpio: fxl6408: Support optional power supplies and reset GPIO
  gpio: fxl6408: Add pull-up and pull-down bias configuration
  gpio: fxl6408: Add interrupt controller support

 .../devicetree/bindings/gpio/fcs,fxl6408.yaml |  96 +++
 .../bindings/gpio/trivial-gpio.yaml           |   1 -
 drivers/gpio/Kconfig                          |   1 +
 drivers/gpio/gpio-fxl6408.c                   | 564 +++++++++++++++++-
 4 files changed, 647 insertions(+), 15 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml


base-commit: c6d8ebd7324cefda867a701b4341605b681aa3f5
-- 
2.25.1

