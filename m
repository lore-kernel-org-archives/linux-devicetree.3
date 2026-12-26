Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248427;
	b=na+5tosp9PDkFsndJtnRugrzpl7QEmHLGq3s0L0MsZpJMahKDkezBEdvmPwQQH8Bih0e
	 /HAmQcMpQQytHcSTMZVpYgtJndjIAxpt7dyn/R9vkEU65XNIeHlTKnNZuvHcR8RMYIWNo
	 UGXRfWvRaLbmnFO51PmibbFXELM2rcIZqBbZ8sWA/yhqvUfE/B6wmaogbNoMXyauZy2Eu
	 lV6oe76RL3JMu8bc0zmL5L912+L9inyqH4z6EuIzj8JwLPXgMyPWWGuINNh+mr8dQgf3W
	 nK3OzsHPcjtejbBn4wYhMeV3sdjpkKk2pw5wEna9cRq7Av4D5uY9IivmTUjAmvnO3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
	b=FOwTerGtklLkzexJhCCJt5m7eTYoJ5ZWh1I9ZLL6UYZ+tSdDrAuNuko+d9nyJG4ZZ7rS
	 Cv/BaX61zyuoQSv9EyrBizzTD6jCJSiM6u6EM/a3BSKz8yPqGnrK/C+/SsInAYe1vxYyp
	 BwxMwyzMOUdKmOBUY88xd6fBg7LTR8M1BiIq8Pyr+k+53n+BPVTtfec5x3m5kJOiQf+Py
	 1jKhoz/oZsmcw//h9HQdFg898pi+EeCGX+cHYKVy2aoegZdOoblHiqm8/rh32xX0xXMjw
	 QCdqshetJ+5159LFHe4WtuH1nKctjEb15cp1s16BLJ3dtW3OLPQcQTi0Pzgm8SrBKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36792606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36792606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92661384fa1so14030316d6.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798248426; x=1798853226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=ILsbzXtjasNOZ2SIO1irWUvNGjhisA81jgISjXuCMm87T/eHk85gx25M2gOTNQ/9r0
         OoxS4h0khIDgCT9Bt8JOjpb9rQmrwj/cocuBBRz0ou5155mebXgBMOx7hPqbaJn0fzcT
         joXqRpgM8fPbD8NRsZmXcJ80JQM8DLih8EEGkpFKrHOTrMwX40hVKC726WOGVA5NPPkS
         voeS6hjwBgZ3LVRbSUR38LEmNwaslVDlnZqknl/0iBG5lAJWi0RNmBBuA+vAbtclgI7d
         zE40VfcNqiv61Znv7yseFGrldosN8U69bG9/fsvfEqxk3I85f1lK5o7u/tTbaQH8mLmY
         fN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248426; x=1798853226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=S7F5yBJ8ZvQQ5gyxaom/9p+lM6Wn3S+CftMmB/hyB44wqERQz8GVfw8dBsfWgia4Na
         JXzz4CZeM+JnpEqtk4psU6VGBYW7bTzj02a7LybbHH+2y3090vA8piIlOLak3hUgx0FP
         /Qs+LxvXHXt+VNs9FiFzJemzIGEVBrMjKcKFwM6zttTDx3u9PLXbqRHYLaZAyGZUfUe0
         ITv+hXlTenNqkvmnCH4I8K/L/FUS7Lz4ZueRvtwnfw5M8XYamgNhOw0IxVr+MUmWGxRJ
         og1HHiN7trwvU09j/WvoyyfH4uPlvyYi7nEI9W4mAbJ+FaecoxPSlDMnZrqYN6L40Hvi
         wRmA==
X-Forwarded-Encrypted: i=1; AL+hErEgCLtwNwxNuePS3n4jvOjrFu0759T5dyUMmmUM9iQ1zBfKkG3Hyps9IsHS/+IG0dAJECyzuYjDBs++@vger.kernel.org
X-Gm-Message-State: AB4q+uFk7ihEttPz8qDOAGe08jN6uu0FYqgAQm8i99k5bS/pDUgwsQcI
	XNQcKL2A21usWJHXDjKonPI0qzOgLx7wuiKWcahXSJRfK3Ab/vZrO2HcTfEBk4hiJLY=
X-Gm-Gg: AZFdTZeCEnyYoFaUVtpOkKsgEozyxY8dXJSXXnNTTJfhfGQL13Q/9WlkesABbPLWWso
	PUvE0i2V5UF2n8SS0WkMLzg2BbN74OwG8WWEpEtlhxsJpVKuZYgRLsPTfLxgocN0gQfOS0pGAZZ
	ZhCg4glX0JnLFKNeDGeuhw5evU/XPBM95t3wAbvWLXz6mmdkibEqF5HH4lxy5tFXSB5UfrLj5dB
	DD00VdjpN1NPJ7cIowfh6wQl0RlUPYeOzw3UiduhEWWfFnRx5U7OlJojpSWqgDTCLh/KZCKV+It
	OxEzD2QgW+hHeoukh9HCFvU4QxvuBDzrL4iF56syDqcqIUCiS5EY9lC2IyGhLPM8/s9UMCusgA0
	pKp5qjpc8OPPFsbAUoBz1rRBELtKd20CCZtVt7EOfytFiGlhyvQVBYvTu6xp36og/RrXiumNPeE
	8AUsk/zbM5zDYRHQVcwju4bUHkbqO2Ftu8TvAHV54uPFvj1QLO72ZzLMfUyhns4zEepha9jyBqt
	Z6r5sTO+lu1UaxO59fw39xgbIlxXEq/1onTMhsWpFp1AueQob0z7STK9P754BQJXborQrUcAB49
	RNm3mPK81ft2ZehiI/Isr/BORkQ=
X-Received: by 2002:ad4:5de1:0:b0:924:729e:afba with SMTP id 6a1803df08f44-9249fdc7b36mr221170586d6.10.1798248426152;
        Fri, 25 Dec 2026 17:27:06 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm139087596d6.37.2026.12.25.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:27:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Tobias Heider <tobias.heider@canonical.com>,
	Val Packett <val@packett.cool>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell XPS 13 9345
Date: Fri, 25 Dec 2026 20:27:02 -0500
Message-ID: <20261226012702.13779-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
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

On Mon, 07 Dec 2026 12:07:09 +0900, Aleksandrs Vinarskis wrote:
> This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.

Thanks for doing the teardown and settling the thermistor map.

I tested v9 on my XPS 13 9345 (BIOS 2.15.0) on v7.4-rc5 with the merged
board thermal zones (1738fe52e5fd) carried alongside; 1/3 and 2/3
applied verbatim and 3/3 applied after re-contexting the pinctrl hunk
against a local camera carry.

1. Probe, IIO labels, and thermal zones: clean.

   dell_xps_ec probes and binds to i2c5 (0x3b) with no dmesg warnings
   or missing-thermistor messages, and b94000.i2c polls steadily
   (~90-100 IRQ/s). All seven in_temp*_label entries match your
   teardown table and read within 0.025 C of sys-therm1..7:

     in_temp330  lpddr5_therm             40.241 C  (sys-therm1: 40.266)
     in_temp331  sys_therm2               35.114 C  (sys-therm2: 35.108)
     in_temp324  vph_pwr_therm            41.534 C  (sys-therm3: 41.541)
     in_temp325  usb_charger_right_therm  35.084 C  (sys-therm4: 35.090)
     in_temp326  ssd_conn_therm           36.309 C  (sys-therm5: 36.303)
     in_temp327  vreg_rtmr0_1p8_therm     32.295 C  (sys-therm6: 32.283)
     in_temp328  keyboard_therm           40.228 C  (sys-therm7: 40.228)

2. Lid-close interrupt on TLMM 66 (IRQ_TYPE_LEVEL_LOW + IRQF_ONESHOT):
   not an infinite storm, but a tight burst on every lid transition.

   With handle-lid-switch inhibited and /proc/interrupts sampled every
   second across a 14 s lid-closed hold:

   - lid closed:  0 -> 856 in < 1 s, then flat at 856 while closed;
   - lid opened:  856 -> 1330 (+474) in < 1 s, then flat.

   By comparison, gpio-keys on TLMM 92 counted 2 interrupts total (one
   close, one open). A later lid-closed suspend/resume cycle counted
   1,169 on the EC line. So the EC deasserts EC_INT_N on its own after
   a short active-low pulse, which keeps it from locking up the system,
   but returning IRQ_HANDLED from the stub handler without clearing the
   EC event causes Linux to re-enter the threaded handler several
   hundred times per transition. Either acknowledging the event in the
   handler, switching the trigger type, or deferring the IRQ request
   until event handling is implemented would avoid that.

3. Suspend/resume and key-wake behavior:

   The 0xb9 suspend/resume command works well: the capacitive touch row
   goes dark in deep suspend and comes back cleanly on resume (0.31 s
   suspend, 0.71 s resume). Over a 29-minute lid-closed deep-sleep run
   on battery (with USB host wakeups disabled and local RPMh clock
   fixes), adding dell-xps-ec cut total drain by ~0.18 W (0.78 W down
   to 0.60 W, 290 mWh over 1747 s asleep).

   The key-wake shutdown from v6 is unchanged on v9: waking from
   lid-open deep suspend with spacebar delivers no event on the i2c-hid
   keyboard, while pm8941-pwrkey emits a short KEY_POWER press/release
   that triggers logind's default HandlePowerKey=poweroff when no
   desktop holds the power-key inhibitor. Holding
   "elogind-inhibit --what=handle-power-key" blocks the shutdown and
   resumes cleanly; lid-open wake via SW_LID is unaffected.

Holding off on Tested-by for now because of (2) and (3), but happy to
retest v10 once those are settled.

Best,
Liviu
