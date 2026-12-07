Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650444;
	b=nj+a9LJ8tL3UMsYEXxgrDTA7zixNK6stT3gRz/6zZsl1ckPQjWTOE0FRpctXDFWiciYs
	 isobdNwcpippRwRwd24DGUvN9gY4Q1N9SAiIXEakufXtf5TfXTtU3maPkEfDgmBfnkA0m
	 SM9pAWAZdlxW/W6qPA/4kEdzaakGuMXK0OsDvYWDmgsylmYzeVaAHVqWLl9Q/AAtgADBO
	 fAaZD3zzwpv45By37teqI1u8ROXVGT0+sgm64j1w78kmiuUW+WlsjZsKeclMpD6y9Bd60
	 8ZMlgW0lkGVznHVabm2FT1tIk3zRGiYf73jW5rta2UMcjN21bt3I28uGP8fF0H4B4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
	b=FONxLSOxRzEpvtZ7UQ4B7/HBASUxyFZljIzoc8T5txkEJb6pw2bWW5JhQdNr0BkwXoKg
	 nysNckhYJ4j4i1VnH7MLfyYqOJCbNuqMzBFAm/4aKken5xRDlJke9764NWDHvUKSf09um
	 0nlJswN3UZM/ulr9RFEK4JKncpCrGxCidsmBFmt1DZrMhiD3S/4PPsQC5fhGaG+FT+TVO
	 kYmB2O+5nh1mhQNkSNyFGcibR7zTmpJ8XJmV0Lg8bBPLPQuBR1N3/TJfQOlxG4I75O545
	 hvBU09nN2pFmIuD+vFv3weOqW0IiwzzqSCtaVvumB3fkS2tK4bA6gPDNsvIonvgwjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A8B606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6ddef424972so2886177eaf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650443; x=1797255243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=Lb7t5IjhBl6+rxCts3/6G9Qx+tBXV7oJQIYO6gpVLfQGJeO36MPfuKWwwn6g2Or7A6
         245MgRThFqvvWZyTCeDl3AgfSIW71elPzRZfDgSmyp7hL4AnJm2O02l/hzkSVsWVLw9Z
         fRXYG/Hx8tuvWhQdxGfEPmpsqwboIax00KliWMYhiF3ONNsG1pCMhxW9Rei4V030oc7y
         HB0opGklO3KW9mzpEPa2fmOvpX+ThYkTecmqZcD993CExVT7zH+cEsdxRJHB+zjC84yN
         opp9cQwRFd3KniRwb7ls0hM604wqipf8FG0b/tDhPEXUUTXN+t9V1r8cmIoPeFNuQ+MP
         fcag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650443; x=1797255243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=ySSObM31mWSgKoH12k2B1YTUBrz2kKt66gkhTy8rQjczyPEmTy3AZIWWPK5NgdZ0iO
         Sa/QiQ2zDX2SdPVxrPlyK6AX7yCiGfSwAITGc+OasnhaMIQ/kczES/2ZYBdN5lnGGnoe
         m4M4vEjeALGbDh6C5XwiANY6tWlum7qkr3uYNb+w2rOF6KcL3bu7ZFX/Ftm31GPX4Wiz
         JB/PZHzWicyDC9BTAoMUNWELeR0L6zhER9E7Uhxp9u5dN8bLqJv9ZhMOF0Ux2wtl9BxN
         S/5wBhZP8s877+/4dFgK1IKES3vNYV7nXJAObKxHpFGYZnqPbCvvX2jSyavxl2y00B3Z
         cb5Q==
X-Forwarded-Encrypted: i=1; AL+hErHKKn6YV7ndRW7PgE1zEsureeX/ojEXsN922L7FT90wvvZzhJAM05TR+IpYzMH7nUs/K9U8E2PyTfWN@vger.kernel.org
X-Gm-Message-State: APuU4Z978zxPJPPY5Fg5B2eg/6YFiVos53S4lMganav+GAmM5SkFRLD1
	6dMz3i0I0pbaSsI9VY+ES8BLszbyNbu6okR6lw30vEXpDAlAkRtGtr+7
X-Gm-Gg: AZFdTZeljXS/mi2dwwuv+RtBLICOcbuVstpEzhWu0VMmP/JK4qvoVH36hzIiu5Gg0fB
	UYqrWiyH756z9HoG0mAcNRZUt0HficzJepuSR6kSvkvDxbAP8z5HVT0tMiUlkfdYELQcO3e4ITQ
	H7AYLZ9Tu3i+hKIvtqIMAgUEg7IGPCTM/ERbXHH7Zeiyi00VWqptmz9sUpUx9JY3l6muDvR7Xq5
	BvSAKtra79B2mTlLHZNNkJzQv8ew9KyGKhvsaZpnOZggVXsC1a9pe3VDZKCaD37i6s//IjVZQ7d
	M6X42I5jiKaA+ekI0s9mLLwFybaPBHCi4DNQ+INGBGKhgyTnyeaw+pKCN9poKVG8u48j1eFSmJB
	dSIuo+tC1NYEeOkfqrlBWqq6EQmOKEswteen0nAuPcepWyEB+cqs8WBEdryDh5QDft4Bb+EJtu3
	wUYSfBE4TYbwggnXFQ6JRmvnErULDHLO1fwjvrZv9Y5XzxYGtacOI1w9mxKIlNqTG6M3fPAwYiw
	1GknqP+k0PiC/8vQwYrWzUET1bnm64PeBC4lBl9iG+8dMGjpviJNcfK1hCNjPYUBj4hJts+NRTt
	pbd+wpH0pCIWQCMmItf1FCOYdb70/5r23QB9EpCWX/O2urM2
X-Received: by 2002:a05:6820:c7d0:b0:71b:e476:fcef with SMTP id 006d021491bc7-71bf208b252mr6090403eaf.47.1796650443206;
        Mon, 07 Dec 2026 05:34:03 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:01 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:39 -0600
Message-ID: <20261207133341.6866-1-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
laptop with the 12-core Snapdragon X2 Elite (Mahua).

Tested with Ubuntu's 7.3-based linux-qcom-x1e
kernel. Everything listed in patch 2 works there, including suspend
(s2idle).

Notes:
- DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
  programming on Glymur" v6 [1] (tested with v5). Without it the stream
  runs at half rate and the monitor shows no picture. With it, about 1 in
  4 plug-ins still gives no picture; replugging fixes it.
- The GPU is enabled as in mahua.dtsi. Tested with the msm driver
  patch from "drm/msm: Mahua GPU support" [2].
- Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
  which are not upstream yet. The headphone jack (SDCA) is not described.

This series was written with the help of an AI coding assistant
(Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
the laptop's ACPI tables. I went through the regulators against the
ACPI power votes for v3. I reviewed it and tested it on the laptop.

Earlier bring-up report: [3]

Changes in v7:
- Add the edp0_hot pinctrl state for the eDP HPD pin (gpio119) to
  &mdss_dp3, as on the other Glymur/Mahua laptops. The firmware already
  muxes the pin this way, so this only stops relying on it (reported by
  Sashiko)
- Keep dr_mode = "host" on &usb_2. Tested without it: the role switch
  comes up in device mode and nothing plugged into the USB-A port is
  enumerated (Konrad)
- Link to v6: https://lore.kernel.org/r/20261203192550.1426401-1-jeff.roach0@gmail.com

Changes in v6:
- Drop the data-lanes override and the mode-switch/orientation-switch
  deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
  USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
- Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
  port (not tested without it)
- Rebase on current qcom for-next
- Link to v5: https://lore.kernel.org/r/20261114020509.632311-1-jeff.roach0@gmail.com

Changes in v5:
- Drop the &gpu and &gmu "disabled" overrides, mahua.dtsi now describes
  the Mahua GPU (reported by Sashiko)
- Drop refgen-supply from usb_2_qmpphy and use the common l4f1. The ACPI
  tables vote both l1c1 and l4f1 for this port, so they don't decide it
  (reported by Sashiko)
- Drop the stale regulator sentence from the commit message
- Link to v4: https://lore.kernel.org/r/20261110202445.14100-1-jeff.roach0@gmail.com

Changes in v4:
- Rebase on qcom for-next: drop the PMIC includes, &apps_rsc, &tcsr,
  the SMB2370 repeaters and the phy supplies that mahua.dtsi and
  glymur-cob.dtsi now provide, and use the new regulator labels
- vreg_l2f0 is now 944 mV from the common file (was 936 mV); tested
- Keep refgen-supply = <&vreg_l1c1> on usb_2_qmpphy, which matches the
  ACPI power votes on this laptop
- Move the pcie4 endpoint under &pcie4_port0, since glymur.dtsi no
  longer has pcie4_port0_ep
- Link to v3: https://lore.kernel.org/r/20261028191800.27829-1-jeff.roach0@gmail.com

Changes in v3:
- Set vreg_l1f_e1 to 904 mV (was 880 mV, copied from the EliteBook) to
  match the ACPI power votes on this laptop, rename it to
  vreg_l1f_e1_0p9 (Konrad)
- Add Acked-by to patch 1 (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20261026154001.9323-1-jeff.roach0@gmail.com

Changes in v2:
- Add static data-lanes to usb_2_qmpphy so the PHY uses USB3-only mode
  (reported by Sashiko)
- Drop the Assisted-by tag, describe the tool use in the changelog
  instead (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261024044650.9936-1-jeff.roach0@gmail.com

[1] https://lore.kernel.org/all/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20260925-mahua-gpu-v1-0-0fa0bfd8d315@oss.qualcomm.com/
[3] https://lore.kernel.org/all/CAAnD8Rb4ZZrHFWMJayabioB_8bOHh1mqZ5LCXZz0jTNGMA7UZQ@mail.gmail.com/

Jeff Roach (2):
  dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
  arm64: dts: qcom: Add HP OmniBook X 16-cp1

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/mahua-hp-omnibook-x16.dts   | 638 ++++++++++++++++++
 3 files changed, 640 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts


base-commit: 1efdc78dced92081a648d823589ae975558deadd
-- 
2.55.0

