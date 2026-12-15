Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=OV054raIwri6y7i2KUqcKadrJ+pvVB6kqefe6MjmR0i8u2Nz1/5NNduxkkm/jBKLTe3o
	 kOUaF3PtCUba55y+AerQx+HQ4M+21U/dNjcW2iBsSkfTUaVZL4PiqoBQ3AiXjcgsa5+uh
	 tK+SFETgUfnfJ3rHgQ/DlhpUBIwcAMiQdOMMKU8HcJOzP3Gc/DgV4g9SJEJp9EPeBDpst
	 UpKWN33b30jjAvs+4j+lbXdzLUyCHd+iRCjo5WGBHObPB17ARVsmfFHiRfbIws8qM1cRi
	 mtS15W7WgzqIALse2FZEJ5mA+febyWZlu/glnVCb6rYoGq58LJIX6dji6vUERxWW80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=;
	b=YVMC41DTrspd8erwESX5+dTa78fE6mx0na+MJiOs+Tr/p+3coT0hEzNcC1MElgLeP44/
	 K4f4a1xx3w1653cdbwENjctzlqFlpNNdNp77Opjf3FZdfF/cebV6AuL7tGvwgRv53AFD1
	 Zz8LkgnkAiCpaEXYjp/NXnZULHR9JM1Yn4YzLlZpFkW4Ih2nFTP0hAq90IbSixMHIq0Vb
	 7+1A3fa+AYio9ZU/C8CVT9W3cIKzibQ9tmaGfeKNHtPaTjuSnSBMxJ0WITIC0+90CGVWX
	 gLzsHOl6sXxwnVE5hO6X2ITJ8CDag0PZ6Vb4haCmQ5f7XNK5MaS6MYj2GZw28HjimEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33009606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33009606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1049005f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374437; x=1797979237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=;
        b=Be/a7rDozxkLgMQCqOljAuEtA6RcoxPFOcnEn5Ep3e8oXL8gUeyRSppRRnXOSF2HBO
         QVaapzRMGbJ+EcSkgcMDPk/LN+740mI7KySVHH+VtH75rJRA66K+S2/Ti+bmTxMTdYgC
         V+4wGm8cL6nZF3eud68PfinH2bHHjHzkQHmCji8qvKRaDbO6uZwiS2YzDpXE7cA5aOHL
         QYQKnF3GO9dZn94XU9g9IoMNmJpEZgdjRzIVZ2jyV3fNOg9hE4wOj/Tx6YkgJv05CmXT
         L51lNC6e0VlSuGUakm4uDdanukx89BXEE+WpdBH7I0SnCBzyQUg6imFsQgQ/ut4k5/nB
         0jQg==
X-Forwarded-Encrypted: i=1; AL+hErEC2KfFDX1emDLdmSGdkVuml9ZDgwhcd4HlpWlJSGAPaKR7N0THpmfELde1VXrxiRIite/XYD/7zHfU@vger.kernel.org
X-Gm-Message-State: AB4q+uEx05ZG/rpIct1EcVIacI+wF4fs43nIn2kfIeBqiATpSddl6HYp
	nNTodeoJVqvUSCPhYRDyoj5ecjJg4xhwxN88BSUVI/gm/EFvpsH2Fx0a
X-Gm-Gg: AZFdTZf7BbiQ48STLj7aBbVYk0L9u01mZZl7e89QSysHu9c3Q6QSAII+PtNjVpHaGFy
	cXkoFni2XS5M2FCbXzcBsnSYI7h2Ds0GsG3ilZaYpObnInNaiJ0iKMm2vhPtDDemtO7Yjkju3yr
	coBvG26p83pp1gN7bkNFMnYJfK+jvDHWgCqoG/JwUQUmYhSIl7hhW564Vr5A7VNe5Vp17yBPhKv
	s6Nfk+KhoHNh7XFb/ipQdsGZFX3nDif+7QxggLyKiiPGPN+ATC8cwC9nZLajgFxoFnbq2qm55Fz
	7TgNWnCNrxoeJa+VgiEJjnrlvF8oLsHj7BLrHLZ3YHnkJmbeh48a0m1IMOhqt3IGmN9KngAt8V4
	qVgJIAWUCnld8Hpr/8+HWhd1HmJW3KjJtqqcdqU4i4tzi/gkeynE/HTpK/CcMJVb+lRc+Qpkb4b
	Y2U4wkY7gitPGImuQI1ccjuga7tCyqGcTWu4Nvhhq8QcqPOqj5r+WABzs0SS8s0Zg2H+ujvUkEA
	e+8cTWMSH4J5EHqLSn0mqPbL0j4bRN+keiVgv3Et8buBvq0m0FsLlQjbOAo/wRRC4rwdPnUK4YT
	ojzKVjcAhv5mqwPtAlsZGXTq0pziToW8HGjmS8ZB6SZyKPrgJ/B1NP4hCO61/TX5HE+cX1tmCMH
	L70H7CCzqVdapqr+dXDDr5gdU9A==
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr1426975f8f.11.1797374437139;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:26 +0000
Message-ID: <20261215224031.292008-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The meson-gx driver turns HS400 off on every Amlogic SoC, so eMMC
cards stay at HS200. This series enables HS400 on the T7, following
the T7 vendor driver, and enables it on the Khadas VIM4, whose eMMC
(Samsung, eMMC 5.1) has its data strobe wired to the SoC.

 - Patch 1 describes the eMMC reset line of the VIM4. It does not
   depend on the rest.
 - Patch 2 sets up the data strobe and tunes the strobe shift after
   the switch to HS400: it reads EXT_CSD at each of the 64 shifts and
   takes the middle of the longest working range, as mtk-sd does.
   The good range depends on the board.
 - Patch 3 tunes the CMD input delay, which a 200 MHz bus needs.
 - Patch 4 runs the first clock input at 800 MHz in HS400 only, so
   the bus reaches 200 MHz instead of 166 MHz. Other modes keep the
   crystal, as their tuning needs a divider above one.
 - Patch 5 enables HS400 on the VIM4. Without patch 2 the driver
   still clears the HS400 capability, so this patch is safe to apply
   on its own.

Enhanced strobe is not used; the vendor driver does not use it either.

Tested on the Khadas VIM4: sequential reads go from 146 MB/s (HS200)
to 172 MB/s (HS400 at 166 MHz) and 184 MB/s (HS400 at 200 MHz), with
no I/O errors, also after warm reboots. Only this board was tested;
tests on other T7 boards are welcome.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches 2, 3 and 4 are for the mmc tree, 1 and 5 for the Amlogic tree.

Lucas Tanure (5):
  arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
  mmc: meson-gx: support HS400 on the T7
  mmc: meson-gx: tune the CMD delay for HS400 on the T7
  mmc: meson-gx: run HS400 at 200 MHz on the T7
  arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC

 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   7 +
 drivers/mmc/host/meson-gx-mmc.c               | 173 +++++++++++++++++-
 2 files changed, 174 insertions(+), 6 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

