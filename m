Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510794;
	b=5TxQEeLk2VZFRB6qWxUHu/3ipzujP20ZY3gekG98douViAOXlhUfWu/X4erDTF2dx65n
	 zDYpu11GBWtMFh2nuDXRc9LVtrczt+FifCdqqeZi1b/xjWCpOQIDVgvscO9c6Szc7548M
	 W8zxdObvLvqbK6JhV8IiIRLz9n2litBEDU8QhVUeJAn1lNjKwRqtovZ0+3zHDbw+JQElq
	 hIj0PVSPVU7sAT4BJJgrOykxKZa3TmdNAFPtdc2oe9M+x6a/etXqRfirtJSUMw0wD5zVs
	 +LYdPRfm4B9OoQDDY5dJn7aWG6QeuD5Di+7rgx45/KQhnCUeys/J677whDRIKc4FDCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
	b=CzjjxzK0qTutzO7aDmqyNOa6sFvvcQ6LFuEBECp2BdcaX0COJjNL8OiAYieVn7mfCqEA
	 Rc4aKeRF0hYxZJcTnXNNhJEUeI/DqU4Gc0AsKazndoKjtIgnFpSL6aaeui/ldYlhNR7N+
	 cNd7aPsdGcZnh73Uny61g2vyNOKmn/JjUUJ5nD5H1iJ39lmjZQnAOsgV7RaTF2STimGdM
	 BUgh6Chifk2QrfHtp/GwEfp+iV0o6i1cWUGi7gMjpRmh/6l2874I579MLmM6DRPLGlJFe
	 yz60loWdfAHlBVZQIDpBlC2qDHu04HShhG5iskpWbehmkVkedZ4h/zVTZVolCmQKmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki3w87kR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6BE606A333
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki3w87kR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so21518095e9.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 14:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510792; x=1797115592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
        b=Ki3w87kRaHiQQrDmU6vsVwq29xZ8czYSuJLF1zzSorMoEDgZaYpyzNUXaDBMzYS62h
         pn3h/BKDSK0v1anErSANWputBGz9w0m94/mvVlwwUB+7EHMrmDJt2YuJX1xj/FVTJeWg
         JuuqOXmxJZgDQrksFysnc5HYIxN84dvJT1qJ9t2VgLMk/FLNnb4X4VPDKbXEhIqIfNMd
         r7rdNw55dTHN56MLhHqFjC3NFnxdVQy52/eqsb50dcQ1EycVjVOA/YVufs2NuVbkysj0
         w1LQxYcncrwwS97/EU67wndgHnXPjV6S73HYDqHE88XD8/MQEuZCbZpAM1DpIW2VAa7/
         dSTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510792; x=1797115592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LJ5Mi+thd5YG2/LvsH47cqXiJI3udMEPkcE+D7vRYQ=;
        b=gnpH3wSlP4CVWia7nPtQWdh/XQj/BEf8nqamM0ab2KJw8Rm52rlvyZaMF7bYxzXNBC
         u3gHogdp6T5zARPduLP9lbr2itWViz+0VOFlehpRSiVBZ8ZUqU6pQOYGb/3/WgzPodc4
         9rDGwTEjJiFQGSzz4hzRw4Jon5DEvKI/0BT2sKY+36DPGPO2LiUWlu5uBMagQoCjblkY
         L/W7YUR5It/4e0w/QIoTUgOfLPvevJDOZ8kMrVtlCe7yPaAZEao4MJCy+uLIIEAXipNP
         y/d5WtwMiw7eueRupxP04d6idXhtX45G60Pn7OBE7SPPp2CNyk1dCuT+dYQCiC8u5GpX
         1wXg==
X-Forwarded-Encrypted: i=1; AL+hErFnj+OXqfUL18Jj2n5hWQ8p19mt/vPiKIxPulWuyQh13KPoC05Ao+Lml58oK015POPpveRYlzLo81ht@vger.kernel.org
X-Gm-Message-State: APuU4Z+6sojZ73/xqZjtKJSUW+taVmIJ7YnYu9EOZwePW9HiOVJovJbb
	q7C9mGjvEflyZIuFol31OnX1LRaQVsqEuwwmiYgdtdchSW6GnygqVh1g
X-Gm-Gg: AZFdTZeKB2CC3kipWE9y1KxwmiAioMYDRTEXKSjNeStiv5d5nVRrRaMsy8FtJF2DzXd
	deV7n+lh0fmBQuDAXfkHrIu5WKrGpXyZ1prnTFDL0UeU5gIuW2+vztIUd7ty5AJhHiU4etz8Eyf
	th+HgPpkgqiVH3YAOWbu5H3qEDmrQcNDX4SVXwrOBdDESF1OCNEzYoaddrDsy/roL6WOHdAbH4L
	tnzKsds41Xh3BgVtq0SEGhHXlEyVm/LwvuIqUXbMOWYp5LXgFSf/mcc9YJkg5k5hpIDmpuMVua8
	/alrGHwe5JjlBbMAdKncu/m/KeSR9jlXFD9XsyPSUIJC+GsYb2jKOMZVEHLSQwldwtFVkBVkvfI
	fsJcSUnbVMfuJL+jiMYLyTsvkPjmLI+q1ItKoeEwF8i93lxyL+82TgvFxa0MizeDhwr3PZ3xeOE
	VQe9O6x3uWqmrtkD1pcdAiGH/Gu8LB00BRE6DkYL9MJkG+IScnlibgxG8FJCuOtaP1v2jw0y+uU
	MZd3zagjxcOKdc+S75y+l8ldIBIEVQuQACmhj0tqn+YuC8I/rLl3KPlFBA0GPsyAhn4szCrJbl0
	kpqZ9U8yY/KGIh5Ke5EV1mSzEF3tqJN6h8xPQyl9rl1YTlsVmMNx
X-Received: by 2002:a05:600c:4e0d:b0:4bb:e402:33b9 with SMTP id 5b1f17b1804b1-4bbeb898934mr107521985e9.12.1796510792287;
        Sat, 05 Dec 2026 14:46:32 -0800 (PST)
Received: from vivobook-s16.fritz.box ([2a02:908:e843:d680:368a:524:e2d9:f797])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm13345587f8f.20.2026.12.05.14.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:46:31 -0800 (PST)
From: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add ASUS Vivobook S16 S3607QA
Date: Sat,  5 Dec 2026 23:45:52 +0100
Message-ID: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series adds support for the ASUS Vivobook S 16 S3607QA (LCD
variant), a 16" laptop based on the Snapdragon X X1-26-100 (X1P42100,
Purwa) with 16 GB RAM.

Working: eDP panel and backlight, GPU (Adreno X1-45), HDMI, USB-A,
USB-C incl. DisplayPort alt mode, NVMe, Wi-Fi/BT (WCN6855 NFA765),
keyboard, touchpad, lid switch, battery, speakers (2x WSA8845),
headphone jack (WCD9385), efivars/RTC via QSEECOM, CPU frequency
scaling.

Not enabled yet: video codec (iris) and the camera.

Dependency: Wi-Fi needs the NFA765 firmware, which is selected by ath11k
instead of the deprecated firmware-name property: "wifi: ath11k: use the
NFA765 firmware on the ASUS Vivobook S16 S3607QA", sent separately to
linux-wireless.

Tooling: an AI coding assistant (Anthropic Claude) helped prepare the
device tree; I reviewed, built (dtbs_check clean) and tested everything
on the device. v3 was tested on next-20261204.

EL2: the EL2 variant boots via slbounce (VHE, KVM available). At EL2
the ADSP/CDSP and QSEECOM don't come up (the SCM calls fail with -22),
so there is no audio, battery data or efivars there. With the default
EL1 boot, everything listed above works.

Changes in v3:
- New patch 1/2: add labels to the CPU thermal zones in hamoa.dtsi;
  the board DTS now references the zones by label (Konrad)
- Remove all ACPI reference comments (Konrad)
- Remove the topology comment; the topology is requested in
  audioreach-topology: <https://github.com/linux-msm/audioreach-topology/pull/98> (Konrad)
- Remove the EC comment; supporting this EC (same 0x5b/0x76 layout as
  asus-glymur-ec) is left for a separate series (Konrad)
- Remove the copied CRD comment about the WCN regulators. The Wi-Fi/BT
  module is an M.2 2230 key E card (Foxconn, subsystem 105b:e130); a
  first attempt with pcie-m2-e-connector made the NVMe disappear on this
  machine, so the conversion is left for later (Konrad)
- Sort the TLMM pin states by pin index, drop output-low/high (Konrad)
- Drop the dt-bindings patch (v2 1/2), applied by Bjorn as
  2d5554af81e0 ("dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA")
- Link to v2: https://lore.kernel.org/r/20261120201127.90969-1-ingo.kubbilun@gmail.com
- Link to v1: https://lore.kernel.org/r/20261113214424.220241-1-ingo.kubbilun@gmail.com

Ingo A. Kubbilun (2):
  arm64: dts: qcom: hamoa: add labels to the CPU thermal zones
  arm64: dts: qcom: add ASUS Vivobook S16 S3607QA (X1P42100)

 arch/arm64/boot/dts/qcom/Makefile             |    2 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi           |   40 +-
 .../dts/qcom/x1p42100-asus-vivobook-s16.dts   | 2079 +++++++++++++++++
 3 files changed, 2101 insertions(+), 20 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-s16.dts


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
prerequisite-patch-id: 85373c0c0ff98ec4cda496c612feffd19f715d52
prerequisite-patch-id: aa1fc72125aaa0538f5aa28e027b614ab3006b7b
prerequisite-patch-id: 56220a324770319f2420a2b114db8fd8c0c6b7e9
-- 
2.47.3

