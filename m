Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219665;
	b=elm+CWtAYv+ASP8CIVJZS8N/AYOD92UIDQkaQjju5oJJUe50TWtxi7BLo9B87uCm1qjn
	 inoac5IOCxUMf2Zfs5nqLHfAAKYBvqV42DGEbzkqRUM6fSwiscRbKjnaxKgNLrJCdq5+u
	 feYVjgfz7ynYJaMM8TA8Hjun+UYpVlNNEmLtpMSEaXXv8JiTTryKtry0faI8peP+6NVsj
	 B0V925ZUH8qvfZ7LSlNvJrzeX17TyD3tc/sNF2iVWXZxNvHQld/De5bGC1YBUtRmJ2hrp
	 5RbOAFaOW5CwQLQlLWp1GhT55/bqtBfrC+Xc8mV9tzJzjboAlb8/d3Jvkh4HnDuTkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8s8+bRs9+2f7uXeGw0Lz8QghrW33Cq4oBEeOOzOftlQ=;
	b=tnbGjhfw63kcJqQ+GL94p43JuBkZryceMw0R0g4X2AwGQALnIsgZK2DCvgv/8cOeU2C9
	 BaI8y6YiNFIMCYP4n2CUKfrRdAPTRoyTeXzZwQ73c7PYJPzAg/lMmyYreCvuFS4NYfC3/
	 zvXMRUuD8JlTpY3XnlQN7RbHmDS0puVmCqr0jQWCc9M27Nuwqaojr3ICpyqbDOuCgwMHm
	 UclpKkNSS+9nN3MZOhvbzGHw04Jm4sITUqXClR0KZ8TIqHhngNsQjAUcn8mT2JDG9Girv
	 Kd+bxYk4It+iFqynWv/r5XYNStbYpK9HhGX4SeqEN3eKbVn8Tx/O2giVyQheksZSnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6FAmdMg;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BDB606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 17:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6FAmdMg
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so977017e87.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 09:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798219663; x=1798824463; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8s8+bRs9+2f7uXeGw0Lz8QghrW33Cq4oBEeOOzOftlQ=;
        b=C6FAmdMg7aJXe0cMISxdzfD52k2+vqb5Ao4gyZcz6q0Mbu5B0nDSPxA/zPUJUJNJm8
         3AgvqhWCcfT9SNjOAtrMbVYAWq+PbsJfGlAvV3EKNGkNNXXW589Zxp+dnOAnbeZdreH7
         m3G+knguLBgl/risTAPmjq4e+gUo52aoC/ZVPfX/KvnAJn0h0YtaNnHdOqS84MvBJ2YC
         6H5wM8U46Pj8q7hTu8afDzt85KS2LMDIWGCBUuw6ZtRCgw7y5KUPcgrS3Jh2EM+h7hTW
         tlxb1D/e1vB7BTY21dzzqJD2lsvUhoaOOkdUwiduO+VjirkId90Zyy2YaQjC1q0ln2CW
         3pDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219663; x=1798824463;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8s8+bRs9+2f7uXeGw0Lz8QghrW33Cq4oBEeOOzOftlQ=;
        b=uZ45NrRwKPwKHHiv9De0OtJpx/3DUIISitIO1kDMaKTaSr3ht0F9i6bgza/3A3p947
         J7dCXyD+i0uvOgvVpw6+3Ti6zkgNfV3acL6DoaGF1Jc12E/3KjXA8LjnzVFWAcm8O3OO
         KlN40irz5eO5k99ssfHTinkF/c1108rLO3GDMplw6i9ZJINIeYSKStykAhb4Mxm0j+mj
         Kfw6XAu3M33HnDsZ3lGaJx3X0qHOlcoE7zVecoap9rTEA0jBcZ/FzRiBZYA8JJhfDXvA
         +MKEtJR8hadP77qBlM6GxhrVfRT1uApswyQlSuuFYbAhPSZTN+ppchbs4WMblL9CsEkt
         TWIw==
X-Forwarded-Encrypted: i=1; AL+hErGbmyf+EDsIa1dd7KPwV0ACgGsGu579gdNzFaY2IHTJRN5/QMrfehqAA+twdgEzBQq6c+rcE/NykgLX@vger.kernel.org
X-Gm-Message-State: AB4q+uGggVmSCjWbvzQ4MhO5ngWLmwd//GBaCbvQ5gATJ3ckYpZAjPmO
	4WSrSb9YG80Hnz9q2ge2GLFVv3p6v89qt8AI27jJTDEdGkF6W/XT2Kc=
X-Gm-Gg: AZFdTZfWSoBPL6QpT+fJPzenJAoZxDB57dgZIGYsJ3/Uz8BWG053RRDF3gL9QdYqsbf
	SdVJriSZHTk4o9Iko/KwZChD9Eood+APaUVPYDApUdPieXTC6GK3aix9c19i24J1eqOy7B/XGS9
	Hd8/YIp4UU+GK9w9wtuVhmqGgqA/aNzZgN3to+PLkwGPKNjmX/jxm52dW/O2A2hzv2Y3NqrjnwG
	esRVYZRnypgT8s+E/c72u7yEbv4TOrc3wb+XZiLUR9YRNKkJE4N1ypijRtio4vY998hqKej9F/+
	ccGkbU8aPA2OV8dx2jT372C3zXdM79oSFipgcL5yfEhZurJZMlSsTq33DZz1l50a+H6AVW2EeUW
	Ie3qKNmKSCQP5kSyLrCfMFByMQ8fZYkRSZ6UdRZEwZKfLiWoUEYMIVRWEfovMoXUuW9m/0GealT
	YWA9Z45kUUWnf4Xy7I6Ehr/ADq3S10AH0HeU9gbOT0RbVbYTvnWgtkYqIyTHx7yf1cBRwORhqud
	J4fBWZ0GWbMOAXmW3F/zmQyCUMYJYvCTgshom3/YzZdWv9prWs/NiPIeBBxdwPhx/poIhxDeUU9
	0bddHbYo+38Czkgt3Vv3OIVK7BWhdEBr98FetrMfla8xGjF+HSxZ3g==
X-Received: by 2002:a05:6512:3088:b0:5c5:537b:3727 with SMTP id 2adb3069b0e04-5c5a3d09e6fmr3119988e87.31.1798219663082;
        Fri, 25 Dec 2026 09:27:43 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm5198371fa.25.2026.12.25.09.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:27:42 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add Samsung Galaxy M52 5G
Date: Fri, 25 Dec 2026 19:26:37 +0200
Message-Id: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MOw6DMBAFr4K2jqPd5SM7Ve4RpQBjg6UAiY0sI
 sTdY6goUs7Tm1khGO9MgFu2gjfRBTeNCfJLBrqvx84I1yYGRq6IsBBDyctHtHMQLHNt0OpGFwr
 S/+2NdcvRejwT9y7Mk/8e6Uj7+q8SSaBoSEmLrIitvXdD7V5XPQ2wVyKfTKKzycnEKmepCiyl5
 LO5bdsP5V7TA9wAAAA=
X-Change-ID: 20261104-m52xq-dts-283ce0fcbc49
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

This series adds initial support for the Samsung Galaxy M52 5G
(SM-M526B, codename m52xq), a smartphone based on the Qualcomm SM7325
SoC.

v1 was tested on next-20261030 with only this series applied: the
device boots to a postmarketOS userspace from UFS. ADSP, MPSS and WPSS
come up, WiFi connects, Venus probes, the microSD card is detected and
readable, and USB peripheral mode works in both plug orientations. The
kernel log shows no errors from the nodes described here. Bluetooth,
NFC, IPA mobile data and the GPU were tested with the same nodes on a
7.1 kernel. v3 has not been booted yet, it was only checked with
dtbs_check on next-20261221. The hardware description is the same as in
v2.

Not included yet: the display panel, touchscreen, cameras, audio, the
fuel gauge/charger and the USB Type-C controller (SM5714). The display
works through simple-framebuffer for now.

Notes:
* The stock ABL picks the DTB by qcom,msm-id/qcom,board-id. These
  properties are left out as required for new SM7325 boards, so users
  add them when packaging the boot image.
* The reserved memory map follows the stock device tree. The removed
  region is larger than on other SM7325 devices (0x5f00000). With the
  common size, the kernel livelocks when it touches the memory the
  hypervisor keeps.
* Several regulators need a fixed voltage or must stay always-on (UFS
  VCC on L7b, the ADSP-managed sensors on L12c). With the stock ranges
  Linux sets the minimum and UFS or the ADSP fail.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
Changes in v3:
- drop the comments that only restate the properties (Konrad)
- reword the comment about the S1b/S7b/S8b voltages (Konrad)
- rename the ipa_gsi_mem label to ipa_fw_mem and drop the memory-region
  override in &ipa; 0x8b700000 stays reserved, as in the stock DT
  (Konrad)
- keep remoteproc_cdsp disabled instead of deleting it, the thermal zones
  in kodiak.dtsi reference it now
- drop the s3fwrn5 binding and driver patches, they went in through the
  NFC tree and are in linux-next
- collect the Acked-by from Krzysztof on patch 1
- rebase on next-20261221
- Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

Changes in v2:
- framebuffer: drop reg and unit address, memory-region is enough (Konrad)
- dt-bindings: nfc: samsung,s3fwrn5: add pvdd-supply; the s3fwrn5 driver
  enables it, so the NFC regulator is no longer always-on (Konrad)
- enable qupv3_id_0, it holds uart7 for Bluetooth (Sashiko)
- reserved memory: drop cdsp_mem/remoteproc_cdsp, the ADSP region covers
  them; replace the overlapping video region with camera_mem (Sashiko)
- Bluetooth: fix the vddrfa1p2/vddrfa2p2 supplies (Sashiko)
- NFC: edge-triggered interrupt (Sashiko)
- raise the minimum voltage of S1b/S7b/S8b to the stock levels, lower
  values starve the LDOs and the touchscreen loses touches
- Link to v1: https://lore.kernel.org/r/20261104-m52xq-dts-v1-0-b198f02912ff@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: phone-devel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Asdlerto Korry (2):
      dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
      arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   1 +
 arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts | 845 ++++++++++++++++++++++
 3 files changed, 847 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261104-m52xq-dts-283ce0fcbc49

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>

