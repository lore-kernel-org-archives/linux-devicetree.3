Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419792;
	b=uwFg+P3KE8TxCDeXovCs5Fh1fqzLomt4vJLKrxgs7tYcGlqP30d+qBI6Fem12K2BtFed
	 pjQhcoNtPViAezo3//fJIagxLArNmNvHxiqBP0Vd3USOUAgeG3VYNA1l+Zf8c21NVUBsB
	 vxPXw9Bs6biERQD4gjQY7WzrgDhoiUgrLiPNo9kLVaYFEwufl/CCrZDFHmfDNR4T2dMVS
	 VdjncN7pra7Ok/B9Y9i8HRTqLKaG2gbf/9UV9x4moFG5iMYzcA/63RtTAFY0lmrmf1+1j
	 0AL/K1MfKKx8B+HshMzc+W5i/0xfZ0df+ZBE1861DGiushBVcaNYaeVkjYwmLOWXo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=;
	b=3rd/PIDF4WmHtEX394raaXdzu2fncSQgkUjkRy8Y56PNyJB+NagnIJSS+O2MzlZQK98z
	 3tLZFpcVot24YTsDXI6l4YTA4611zWAh8fnP7Tpvp791cR2Jz9MHWlJLLoETTh7/3WkF7
	 MJpBZOcyLEAGlkdN1aL0m0M58hsXoOL0b96tH9w2xRH1NPbpNLME3E5F08H1KoPGWNlKm
	 3BjO1qJ2UYY00OLBP8QTjNcgrqZX6UovTYHe8mW3HHC/4Xl6X8SZ6PNtaMoYHSgSlKjgM
	 JTK5AWjhZZrK3Aaq4vBJCfRcAP4sqwe0ouIuYhGh5Rp4s5FO6ViGR3FG9ZBBPxtZ+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M0NynOs9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2447606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2447606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M0NynOs9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1211837f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419790; x=1798024590; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=;
        b=M0NynOs9j2LQzwnZVsmAJIAb+xx0GoTLfv5OSLG1hOmE56L6vxyIWEeklxKX703ynJ
         O5MZ4wU3ka1Kn/I9Ymzmr9h7iTTvDxWNC341U4vc5JjlTuH+AZHc8uhklm4uRwyjb3A1
         wsvlFbWGqtxF3TpZ0WeWpuls+H1+zgbHCEWnq+x+bIrsfZrv0nx2qmbgae002lYFHZHo
         6CQhPDyxVWbdaBa8JOgQxXPVj48o+iqMbGEh9DYeIbRafp135+3hl14A/Dxxcws7o7Z1
         JXFbryFZZ9+Gh2eAKyy9TjOBuBdSslF3yZ8AcDvjnosC7HEsgy8CE9OhUeCJj3+K7u/I
         9HEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419790; x=1798024590;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=;
        b=a8dFAajH/ExrY1wwZ3L5RW0nh7sT2Aum+B4aRkgqccXunOKYPccLPGezUaArPz6Ne0
         X6Ts7Q7XO92ufArx6NBNIxEOcblnQ5MgIJOxxaCknCx8+4c6n2h6OYBDTL/rFnC8d+JF
         eeAm1xX++d4WcXao5pCWODTumu/a3rIA7eytrVg3IUHseIoipJBDuDAlB6e/I/2bTrNG
         mup8QFO97TvkDlE+dqpFHS8Znof49mEIYk84AwY/Do7/UsuPnfkHaRMplXF2u50Jf/MW
         IFoNK1DENqPt4g4jUQLvvTJGzkF5ajIffbvymAj8GfGZHb9MQkOcPLsrIrusgLVhh8W6
         KpUQ==
X-Forwarded-Encrypted: i=1; AL+hErH3zhFmWyl4c9LSIn0tNyKekfWTmXjkQUOQYk5dvkbkNnDuQotIWvKjvyPbCTAAUX7GrVS9NaOROFoN@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Vcw8wWDNusK+sVv50ZwhZx9hzWqJ/58nhqGQfdzs7krkl98g
	a0B3+Z8GhIEd/LW2B9UTypHVuOQEdjJ2SVQR74w8FKVcoq1zaSr1rOP5HDj0jMA9hxY=
X-Gm-Gg: AZFdTZcVqNHmHcH4221ylsX0/RPFziBFntBtvGmEmL7Mwdy9uMInnRmJGWRHk8sJ4xu
	GHNGwm5Am9Y82VbDitt6gtRZ4s3R88MmL6/JNoj+tMTzNICvR+aJ40vZUdV5LLAVR04/XJf0Pmn
	rHW1d19ACuq+N9LWz0Ve879aHAQQHlsFPxqSiZcu0DlHZwf+07DlSqPc63aICW0PUDGN2jJ+0ca
	QJ+qMJm4e+QRFeUpZoMGFqBeRModDC67RY+jMjaihKxhpvko197Gd9g8lCfXls+seiVrfbTxXd7
	qnJWewIcmrIOJ1BI6l4wnycajEee0TAvWuFXrQxQj/c19NnWAbPx5LQ3rIRk5WZ66yvOi3aJ6SO
	GB/eu2S+3L64Lkn4oH1ebqKuW3R1FZm/nmBW5TOfyeckQT81yLJmbnNh+y9e+CCKyQP5VqihNyS
	Gx5kGk7GK02CAs5Eygvw5qFScBGzrd4cFbdW7b2SS94F2nQoHro8IBDN8TWZIeXfDcEaTm3kBip
	tQp+/30VmJkUXvuqt9A/UPl1/C6jxlG2XxwTvktzG7N0n+tCDG21hJPnihyXfT2SPxGtNNTlbrz
	SZsRQWwfHqPjyLn2Xi2+gkcw/O7mVvjwFY6LhxikbYn2YHvIkxXx2XS7zixztEoLlZVO
X-Received: by 2002:a05:6000:26cb:b0:4e9:e8e3:13eb with SMTP id ffacd0b85a97d-4ea7fe1ad5emr3386334f8f.47.1797419789776;
        Wed, 16 Dec 2026 03:16:29 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:29 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Date: Wed, 16 Dec 2026 12:16:18 +0100
Message-Id: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAJzImsC/23PQWrDMBAF0KsEreuiGcmSnFXvUbqQxuNGpbWLl
 YiE4LtHTupgipcf/vvDXEXiMXIS+91VjJxjikNfgnnZCTr4/pOr2JYsUKKRTkHlT23sq4Z8CLq
 WRI0Wpfs7chfP9533j0dOp/DFdJzx3DjEdBzGy/1Qhrn32GwA/zYzVLKyXeCOG3QW4C34y3cMI
 7/S8CPm2YxraBeIBSrXsg4ELSu9AdUK4vOiKtBbIxUgSWtoA+onBCmX97MuELU1RhsAF+oNWK8
 guAXWBergiEB5CIj/4DRNN6tuwsiTAQAA
X-Change-ID: 20260831-audin-9cabb450cc94
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8016; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=4bQkRP/Ebcfdw7LcxPGVPhut8J4bMjJ5yOjeWv0w6Yo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxez+XBmsyqIWW7J3LnDQcTQtrUkPNjPb+sLo3NfwQ
 3LJWes6SlkYxLgYZMUUWVim3/tdUKr20DjhZAHMHFYmkCEMXJwCMJHOWIb/UTsfX3H3FXj46lKh
 7Mtp1r4aptmTLuuFFjgsDE/3tls1j+F/vUftmbeedns4/a+7ubNPbPe+zFn+T7/Ywao879uNhQr
 cAA==
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

This series is the 2nd part of the initial RFC [1] proposed to add audio
input support to the Meson GX SoCs. After the AIU reshaping series [2] that
has recently been merged, this one adds the audio input path itself.

Apart from some glue commits, the core commit is the 4th one which adds
the AUDIN driver. Following an offline discussion with Amlogic engineers
it turned out that AUDIN includes several IPs, the most important of which
are the I2S/SPDIF data formatters and input FIFOs, and PCM IN/OUT.
Codewise AUDIN behaves almost the same as AIU: it gets the
entire register range, it handles peripheral clock and reset, it
instantiates the I2S data formatter as widget and FIFOs as DAIs.

Resulting capture topology is:
  pads --> AIU I2S Encoder -> AUDIN I2S Formatter -> AUDIN FIFO -> RAM

This series only adds I2S input support, in 16-bit mode only. SPDIF, PCM
and 24-bit modes will be done in follow-up series.

This series includes all the changes related to this work (dt-bindings,
drivers and device-tree) in order to give the full picture in one single
place.

Unfortunately, since no Meson GXBB/GXL board available in the tree features
an I2S capture capable codec, this work cannot be directly tested out of
the box. To test it an external codec must be connected to the SoC.
When working on this series, a custom hat board with an NXP SGTL5000 codec
has been plugged on top of an Odroid-C2 (GXBB). The last commit of this
series fully details all the device-tree changes which are required to
finalize the support for this scenario.
With this hardware configuration it has been possible to successfully
validate the implementation with:
- alsa tools (arecord)
- pcm-tests

[1]: https://lore.kernel.org/linux-sound/20260411-audin-rfc-v2-0-4c8a6ec5fcab@baylibre.com/
[2]: https://lore.kernel.org/linux-sound/20260610-reshape-aiu-as-axg-v2-0-cac3663a8b51@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Changes in v6:
- Rebased on top of v7.4-rc6, which includes the following gx-formatter and
  aiu-fifo fixes that this series now depends on:
  https://lore.kernel.org/linux-sound/20261111-gx-formatter-use-spinlock-v2-0-763241aeca52@baylibre.com/
  https://lore.kernel.org/linux-sound/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/
- Use regmap_update_bits() instead of snd_soc_component_update_bits() in
  the FIFO DAI 'trigger' callback. This aligns AUDIN with the fixes
  done in AIU. [Sashiko]
- Extended the AUDIN register range from 0x148 to 0x400. As confirmed
  offline by Amlogic, AUDIN spans the whole 1KB range and it hosts more
  IPs than the I2S/SPDIF supported by this series.
- Added 'include/dt-bindings/sound/meson-audin.h' defining the indexes of
  the AUDIN DAIs selectable through the sound-dai cell.
- Krzysztof's 'Reviewed-by' tag on the dt-binding commit and Jerome's
  'Reviewed-by' tag on the device-tree commit have been kept since the
  changes above don't modify the structure of the binding/node, they only
  extend the register range and add the DAI index macros. Please let me
  know if you'd prefer to re-review them.
- Martin's proposal of a generic 'amlogic,audin' fallback was dropped.
  As agreed offline 'amlogic,gxbb-audin' is kept as the only fallback
  compatible and he will use that also in Meson8/8b once AUDIN support
  will be extended also there.
- Link to v5: https://patch.msgid.link/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com

Changes in v5:
- Take the PCM stream lock in the FIFO polling timer callback and skip
  re-arming it if a trigger already did so, fixing a race on quick
  PAUSE_PUSH -> PAUSE_RELEASE transitions. [Sashiko]
- Cancel the FIFO polling timer in the DAI 'shutdown' callback, so the
  timer is guaranteed to be stopped before the DAI data is freed on
  driver unbind. [Sashiko]
- Fixed commit message for commit 'ASoC: meson: aiu: add I2S Capture DAI'
  as requested by Jerome. Since the code is unchanged I kept the
  'Reviewed-by' tag.
- Link to v4: https://patch.msgid.link/20261001-audin-v4-0-2476646118b5@baylibre.com

Changes in v4:
- Dropped the family compatible 'amlogic,gx-audin'. 'amlogic,gxbb-audin'
  and 'amlogic,gxl-audin' are now the compatibles for GXBB and GXL SoCs,
  respectively, with the former also used as fallback for the latter.
  [Krzysztof]
- Link to v3: https://patch.msgid.link/20260922-audin-v3-0-a760312c076c@baylibre.com

Changes in v3:
- Fixed i2s clock divider disabling in 'aiu-encoder-i2s' 'hw_free'.
  [Sashiko]
- Specified const value of "#sound-dai-cells" property in dt-binding.
  [Sashiko]
- Advance 'last_pos' by whole periods in the FIFO polling timer to avoid
  drifting period notifications. [Sashiko]
- Link to v2: https://patch.msgid.link/20260917-audin-v2-0-38de4bc1de34@baylibre.com

Changes in v2:
- Dropped FIFO child nodes from AUDIN in device-tree. Now AUDIN is the
  only sound component and FIFOs are its DAIs. This is the same design
  used in AIU. [Krzysztof]
- Renamed driver compatible, using 'amlogic,gx-audin' as fallback and
  'amlogic,gx[bb|l]-audin' as SoC specific. Fixed also other reported
  comments on the binding. [Krzysztof]
- Adjusted headers inclusion in 'audin.c' and spacing in the empty entry
  of 'meson_gx_audin_of_match'. [Uwe]
- Replaced 'snd_soc_component_read' with 'regmap_read' in 'audin_fifo_pos'
  in order to prevent sleeping in atomic context. Also changed the hrtimer
  from hard-irq to a soft-irq one. [Sashiko]
- Added 'sync_stop' callback in 'audin_component' to ensure the hrtimer is
  fully stopped before attempting to restart the stream in a
  "start->stop->prepare->start" scenario.
- Link to v1: https://patch.msgid.link/20260912-audin-v1-0-7fbefe928711@baylibre.com

To: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Valerio Setti (7):
      ASoC: dt-bindings: add amlogic,gxbb-audin
      ASoC: meson: build gx-formatter as a separate module
      ASoC: meson: aiu-encoder-i2s: ensure clk divider gets disabled in hw_free
      ASoC: meson: add AUDIN driver
      ASoC: meson: aiu: add I2S Capture DAI
      ASoC: meson: gx-card: add support for audin FIFO
      arm64: dts: amlogic: gx: add AUDIN node

 .../bindings/sound/amlogic,gxbb-audin.yaml         |  69 ++++
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   9 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   5 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   6 +
 include/dt-bindings/sound/meson-audin.h            |  11 +
 sound/soc/meson/Kconfig                            |  14 +
 sound/soc/meson/Makefile                           |   7 +-
 sound/soc/meson/aiu-encoder-i2s.c                  |  12 +-
 sound/soc/meson/aiu.c                              |   7 +
 sound/soc/meson/audin-fifo.c                       | 405 +++++++++++++++++++++
 sound/soc/meson/audin-formatter-i2s.c              | 174 +++++++++
 sound/soc/meson/audin.c                            | 189 ++++++++++
 sound/soc/meson/audin.h                            |  30 ++
 sound/soc/meson/gx-card.c                          |  16 +-
 14 files changed, 939 insertions(+), 15 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20260831-audin-9cabb450cc94

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>

