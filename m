Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967115;
	b=V/Z6LUBUW2LZg+w2qNRuXPRyAvBufGe4ejRME5oDgIFokbHc63OL8Vjkzxk+68XhzkUJ
	 z4gnYSIRndqn8bBxGReV5K4a+ZYR0lgXAnBrFs5mUx1VRSK2uArACuJn8Ji9UU33gRNTS
	 gTz6d14hTL5VpterhfnJHP1YgRjMKG8jfYZYh2iSASoniR9cHdMekixa3VXYnRP7EikQJ
	 83TyY2BT/9mfbXmCOgpiaxLOjmRLfkF+wKdWZ9BHknZbwf09djlKF9PET6AcajhZtTaIS
	 FqPVAd1qMVGtZAiTiNILeqFpaUGULqNcT91F0ZE3Sed7umev4tWUiwEtBp/nyY1VGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
	b=mif3TlwhQhCgY0H8VWc8kFXcP+SAVUnM7KteW/H/qywRbezgVWRX3kE4LqZ+ofDrE9GN
	 7woBgzmW6nzEB2zaDD19h/1moPT2wavkfjRh2Vh0nrr9WsVjzhinLrmxnkFAxugiZVb85
	 NfZELs4YDkwBiHQqKZkGjol1poP7D438/xt5fvuKAfQOsylb1WH1JtVhCFJJZLYt8bPJO
	 7PNxVJBJ6qt2Madd5gDgZoEsSJq+flY0Nx78pu/yd5OqUJfl7y2lQG9GXuCXeFxqopc2R
	 ab/M8fDx5gIdOnLvoBPemCdunSIYvkyP8uUiDvI2mUuEoeDg8EvvPyidoqCcI2z/qPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69A7606A33A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69A7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso532099f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967113; x=1798571913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=ZI8thsZAl0KTIFxunDU6Ol2eDPjjtYb7qFG6tcqkRb4GgW+6Rr/i+21L5vVtQqWz3C
         ZGp+jHywU6IuWSnG6+apZI4ycl4tqISUXKQS2NxME0nNH4SSPk2q9LerPdVuAvMmcGEb
         mdMX/c2OrxMBCn4EADvg5NE47gT3IFqq6o8GJ9bpmbkBwFeXedz5e9h9scmFWYLxUrIM
         vHB3NvYNIgYAVvA9uFY5tAlNdz3EASqX9gsxMNubmdtx93TczQQB2Enp+R6t22dYsgP3
         55DNCMN+cPIYTkRBxDaZDIST8G+DaaDdurI8722r2iZGuwscsXgZm4RAB9xVdFzfJ2Kt
         h6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967113; x=1798571913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=zl/wwfiO5Cs/DAJ1EbhxDj1hRDI532lsd4pQOT/JDk0lsFzpaKlN92sejynHHWIT3Z
         grXK/AIt23auYocbMOKu/ywr4yWYAK7iZlh0b7mfJ7zpszhnAkG2tmXkS0D8vPofZbhw
         aRsYK64jkPO88IC9y7P6htkfjP7MvQsgdbbMyREdLt52wyUUlUnxJXSkz+SLuAf+ItPC
         45ZURglapOYbOKtSiz0GAKqVhXLmuOPdB7PxdHeJ7APmjNnneue7rzbKkhyK7IYDAwT6
         pHE12idbTbTMEjfwTzf8mQN15OOui1xi3yDIpkqWAhK86hGJNgAcjOuKuZ+/sshfy5Q6
         t9hg==
X-Forwarded-Encrypted: i=1; AL+hErEZ8CXGqtMoJksmg6KQewmwCyBBxypzBhctdQfx8VaX3OoCp2zFelw84oOTwajb8Dc9gHJuUqq/weKd@vger.kernel.org
X-Gm-Message-State: AB4q+uE0JGA3rz5B1vLscRXNqJ+Mnh5X4jrJnkIBMUjMIYVoXl497c1E
	PCpanfp3THbtLZSpE7InznRvn0ssA7Q1+0LgCxTLQr9ZQh7cZTnTTPn2
X-Gm-Gg: AZFdTZea95qjqhPxNTrWKHq8FvHJvAtSrmIgB/LZCIlEi1LKUoPNMMlrQhR2jw+WHSd
	jltCAL64mtyw8u6C8JquUus1EczmeiRhOPZnHA8kbFoKMAG6UvSag/NR4oi4Sw67kfjCdv9C8G5
	OEDK9sAdFycITWT8w5wMjwyCoO67R2yJI8yD3WJXAhDayRM+0qFkcvYsb6QWMI5qlMZFKYhlCDZ
	hUG/MxBsdG/hJFYreV+sfbY+9qtfH2JYikkGCcuEhJRaxgoLqnh+J3o0pItvY5pWbC3WZizbWEB
	lRug79uj7k0U/Wu1hITqLv3jP/0y3ZMGc+iYyGF/RvFCHJvs+290QzfstPl7D1yjHXB3L9O001e
	C6SvuhthyFjnfJDLLWtWswYtkpHimDkugsENY9nPrK3vK0MSDDacttFKLXCnP1tmm7EZ+KxLg6z
	TDSnHGSVJfNqiBsCb/E9RPKFinT25B49QbYgiOCdvTTmUFJotWDheq90oWIwrJjcDOZaaz91eT/
	+QVa2wF0wrsteUNzA4WiJ5j+TzcTWS4jf5fmWsqSl0wxmcPwRvjturIKAzRfszaOWss8f4YPU+b
	8pRgzs3wEEkTSjroo26HgPV/Dzv5ETD1AqnuU9OFQfhKjZBu00SanrqO0qJ8hJYtSg1p73TGUsj
	yEySuapVYlARrgKC+JXUvnw3bOh0mHyAgPLLddwmngHIqAWhO1DJ6AelZ1HjD6vAbFSLgpTpf+a
	vJ+TGcnsxpQCDQmRwaAN1meGrDliD0JT5eDSbAbiulixVOjLz6BcoF
X-Received: by 2002:a5d:5d86:0:b0:4f1:3785:492a with SMTP id ffacd0b85a97d-4f13785497amr3847667f8f.51.1797967113066;
        Tue, 22 Dec 2026 11:18:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:32 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 0/6] Add APSS CPRv4 support for IPQ8074
Date: Tue, 22 Dec 2026 20:17:03 +0100
Message-ID: <20261222191825.1086039-1-robimarko@gmail.com>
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

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074. Connect
cpufreq to the CPR power domain so each CPU OPP requests the appropriate
voltage corner. Use the SoC ID for AC and HK OPP selection, and use the
calibration fuses to set up the software closed loop.

Dmitry Baryshkov's parallel CPR series, provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.
https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com/

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v2

- Fold IPQ8074 support into the initial CPRv4 driver patch.
- Use the vendor fuse adjustments, corner interpolation and TCSR CPR
  mode. Preserve the last closed-loop voltage for each corner.
- Move the fixed performance-level to fuse-corner mapping into the
  driver and use a standard CPR OPP table.
- Accept a dropped genpd vote at level 0. Release the CPU clock
  reference after reading the rate, and release the corner table on
  attach failure and last detach.
- Register a shared IRQ after controller setup, check ownership before
  waking the thread, and acknowledge on the originating thread. Fix
  probe unwind and guard debugfs reads before a corner is initialized.
- Match the new genpd attach callback and include the HK10 PMIC before
  introducing the CPR controller's supply reference.

v1
https://lore.kernel.org/all/20261201213534.343361-1-robimarko@gmail.com/

Used Codex to assist with the genpd, attachment and IRQ review fixes,
the fuse-corner mapping, and patch preparation.

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (5):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 ++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2268 +++++++++++++++++
 7 files changed, 2662 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

