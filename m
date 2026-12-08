Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725460;
	b=3J27fbkksoPROdAWO0YYtEPrnqLNRJ3vrJC/pp3MX4Zg9JP2C1WUZ0+XEz2CjP4PK0V9
	 z4ZGgq891Uwbj1Gmsg4cZsDYYJHsO24ayPS/wI2MZsQMzJJqHHUjC650dAO+gDDh4e7ye
	 i5xTt5j3ZLP85k8E8mda43hAmZ35Q605YJ9tzKdjD50xxUkPY7S8+Inb2hHtJHz6qPuH+
	 9VK2MnIWt+P1CZkV6TfGuYdID/DbslouIU4zymoKQTlh8TuO6d4oYq36Yb7IaLrf5cjHc
	 K6obn2/0mWCuc3A1F4/uR9uoCC4O7j3mrFtM/A69+J99U5BXGwTPii97NIEoY9y4HFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
	b=1TIxYW87zQt2k5MNe5eHhyBJSre0KEIecUKkIhQnna6BcV0wMCOVuhzMQ5wKaKmHqqTi
	 2hcuIgURHngnyh4A0I5OmSpWzVD1xWgrxkSx/ywCkzETR9oPn5u/MLXYmiDsRMeu5BBdB
	 ttNNcv5ViG1+Nl5SFNdsqC6DJ9QhUp5UEd+z31Vtd/l2ErcNc4MO1s6vZ52hEfpOz0/T5
	 /HZ6dmyU5m5tw4LG6flG1d+zdVFVaYWAZ+CwNdy+QyfqOXgVvBuDLscdh7Sf6FkRizv3Q
	 xUh+M0esLGzU6d85Zgt+UHmtUaPtkKuvH9c4tNKZahetQe0438LKGl/0xMnUWMdjBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0326D606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0326D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OIof1432326
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=95xUFy7PcOaTKslFajOYL6
	BzKF09nYec4yv7eMRDMzE=; b=HAhhLssVd3YFtGeEO7sgKgU459mEtegpp0+MrZ
	qSxu8CbT3N8yVMe9xV//K1RiDSkciVIqo91GcUyaK6Kn6tVU2wfDTlNdbhKe5aaW
	4xobrsh4aVIrZ2DpN9CNULrRPEHHr+go6A56j3T00mDyh7+qRbOgyeJY7NXb32Xb
	Y+mUogG8LHPSOUEzOO2QF9wUCfhobXpc0zzNTcC8svaBXF6q4el0n8QEe2GWd6jq
	JZo1AwOZueWuEw8yXfuzKoP8KAAQouboCNwdLtr/aIMWtOtiCg9CRv82FUjIdbHo
	Owzljss1a4X4/gEA6fl01G4hPARGEHCMobSfO5FJW/eAqKWA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8ncc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so73418271cf.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725458; x=1797330258; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=QEL8fqZDupgJPJi+fGWr8n+COBsoVsuknp+4+UWCWTj60xgfI/ZYWEmvYAzshu098b
         iq1d4A/7RElSJHM1nya8PzgggN/uTsFm4kzsbNRBJ2jVJV46oc8NFrEKZCrxYJgrfDmD
         HI6kR3VvjucZDleEZc4hdz5kgjCi9qXRWIl3FTeMBkoHZFMlk/GzvyQ89yLDIARHpKs3
         aON0iyvaasC/lDQU8n2HL1vb80D1HS0k3DvRgd2UBk66yp4pttkGKnq6UffHxq6keNo+
         ImKj1U8+GveY1GjGnA15Slrk4w0SLxiMG0f++7sTc501x3XYNpC3eMiRpAXd25oRY6/M
         sCCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725458; x=1797330258;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=tf+7KiC/6UzoJ1qRJNgfvx50jMEGaHkZXqViBgD0yLO/nhouhfz8Nc2xnxkJRMZuNJ
         yMiiy5djkRY3e5UPEpE0PnRChTvXAMrkI+Hyw10yWkNtk77dI3xt+3fcYdoWUSPCtfVO
         QoD3PmpSveTLKdaAcYGh2lKCUry/DWxD3IRcPJsmCuVjY+KTak6iWaed+Ab9oZJZmhiv
         SI69xYAc05f+Ftp/eEsT/kUfBc0g0PrasitKDt9HgwXNGsnB/uzDFS1xhwdDhzGp5GG5
         LSa4u+E9MTx2CS28ck11nPGPNFIV1FYB8GYcBMF6KKJ01PgeJ0Dmwu6IG0qOy19J+NlW
         TmVw==
X-Forwarded-Encrypted: i=1; AL+hErESTquDbRlNPJExoNoQlECOxxA/a/fR+WikupaD3Y+SUGfo83GMABMAjF/5N72nd0//jwEE8FVvDblV@vger.kernel.org
X-Gm-Message-State: APuU4Z+nfGjMuq96SbkyJKLhuZfF0EXaP8CYqPC/xzgdUaBUu4hROPw8
	r1pHNxfrY9oYATXq7U3/YjCAR1PpQC/eAaITMiMmJDIAJ+iZ3Ho2tPWvFKMFjiSVD1CCNnTrsZ+
	OqZ3v4B/OKPfm8gbw2S4z/5xpBjcf9IP0qRNV5HbaOJU+smipMaILOtEGJPe85qWG
X-Gm-Gg: AZFdTZc4dqn3tieNApgqbUeUlMpOrqFakgchr3HPP2n2qk2XVmEnkERGZOIOGv2bOOx
	JdYcqddi+mAPR8X+PmFQ1FvcRL9mO6HfHlnAaGoWhWRvXCA5HtirlEKXmQ956f3JJoxWj8Zu6Qu
	KmFSLSnaRFiMfWYN/F3uNDb/0aFVJygBlb/Dt36g+YNb6EvysJnuwgK3SAjaf4PU96rkFom/RM/
	89YT2aaNbA0HcvoR9Ju+IW5lTkqoij+a347SyW1Eps0K1Lc3bzDwUwoKaL+I2Nwt550luwScG1O
	/P9TLuBqNgtKHG5WdAHz0wk8I+Z0FZPHgo0+H6hVPamtEZh/YwhUeumJTUCa9ThqLWrrpDUCguE
	3K356RpiNKpgDSMCXk+ArrJ15dbhRSmLMBqGQ2zProJ68x4HjftAOqav9bAuB3GywzXEjUhIPic
	k4tEan60uCzw4+pG9+dkobf9K3ZbcSfYYdyH8PyS+Yhw==
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355221cf.45.1796725458038;
        Tue, 08 Dec 2026 02:24:18 -0800 (PST)
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355011cf.45.1796725457481;
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Hamoa/Purwa EVK camera sensor support
Date: Tue, 08 Dec 2026 18:23:50 +0800
Message-Id: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALbaF2sC/22NQQ7CIBREr9L8tTSUUkRX3sM0hpSPEG2x0BJN0
 7uLdeHGzSRvMnmzQMTgMMKxWCBgctH5IQPfFdBZNVyROJ0ZGGWCMrYnVvVeXTDdCONNo5XhtZY
 C8v4R0Ljn5jq3Xw44zlk5/Urr4uTDa/tL1af9p04VoaQWRh4axbiW5uRjLMdZ3Tvf92UOaNd1f
 QPqfzGOvgAAAA==
X-Change-ID: 20260227-hamoa_evk-2455daf43d86
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3435;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=LHI1g/TIWGPOY9lB3MH1/coXDWdGAicL/Dza+t7nBww=;
 b=kDSmjE6bxi/6U9CcUYgbjJkWjKavi7cPl9wkEgGaIlOCkCGnuXyamtN78emDCQDGec0TciMHC
 MAO2A0/u0BUCHN8wwIJI2OOun6y1PVkgEo/4LdGs/JtUQ3Zv2i5SS6t
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzuhZ10x0rNZf
 NqCPmv1kS10tklmGHSi31zUhSjQVVKzV3/oZdx62QlAhltDYozCuwiPATFtkDBl97c4dFbyWnUm
 l6V+ZQmoewTxwfe7aH6voLIzIotdGLA=
X-Proofpoint-GUID: Sr1bwcI4VBjbvrxyvSeTFylxdqcE9J0B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX1/qMS/a/E01I
 fIfdBc270fqkfpayY2ztrk/xlOXAwxJVcS/TmBrwM6vh+LlbXmU9Ic/+XNWc8nLKTpBXue8urL9
 2edDs9HKRfPCmHG3gxzV18JXw6LwwsFdp/2l8pH+0wxAjUmK1XvPCjkXmqbzurfzkLSrViHsc7/
 9yqqjQqjSw1YOko5bajHyWaqpKCnNIzdbzJqyZuOKKTdOZo129oDTl7TDYVVGxunGaT9YLXqwqN
 4CdPt+d9t+UvY2MR4TdjnwGxSXuExZKFZ8VY7d2c5L/WKGs9sgDj8yl6KFTcwvAH+sVHcb/ljex
 Wvj//5akFu8L+2J3iRC/OoKT8UVsKVupz0CM/vEu71WKpV5qa4234XMef5ubD540cdSrHqpshXV
 dGAPPDWpR804+MsPiynyxxMtDLIsSOf5WqDBrlKoBQRs40xm1k4g/2ChyhEmMDTXh/c8BajtVnQ
 i1kcYHeGjFgR0XmdJgw==
X-Proofpoint-ORIG-GUID: Sr1bwcI4VBjbvrxyvSeTFylxdqcE9J0B
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17dad3 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-WcVRV4RF7nLA08vY8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

This series adds camera support for the Hamoa (X1E80100) and Purwa
(X1P42100) IoT EVK boards.

Patches 1-2 are taken from Bryan's v8 [1], with the CCI pins switched
to bias-disable as requested by Loic, and the csiphy4 power domain
fixed to MX as it sits in the MXA domain. They can be applied from
either series; if [1] lands first I will drop them and rebase.

The camera MCLK pin states are added to hamoa.dtsi, and the boards
reference them from the sensor nodes.

On Hamoa IoT EVK, add the PM8010 camera PMIC, the CAM1 3.3V supply and
an overlay for the Arducam IMX577 module.

On Purwa IoT EVK, add the CAMSS node, the PM8010 camera PMIC and an
overlay for the OG0VA1B sensor. The X1P42100 CAMSS binding and driver
are already upstream.

[1] https://lore.kernel.org/all/20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org/

---
Changes in v4:
- Carry Bryan's CCI and CAMSS patches: CCI pins use bias-disable,
  csiphy4 uses RPMHPD_MX (MXA domain).
- Move the MCLK pin states to the SoC dtsi as a separate patch.
- Add Purwa CAMSS node, PM8010 regulators and OG0VA1B overlay.
- Enable OG0VE1B in defconfig.
- Link to v3: https://lore.kernel.org/r/20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com

Changes in v3:
- Rebased on Bryan's DTS changes.
- Added the missing PMIC information. -- Konrad
- Split the board regulator/pinctrl out of the overlay patch.
- Rename regulator node to regulator-cam1-3p3, regulator-name to VREG_CAM1_3P3.
- Link to v2: https://lore.kernel.org/all/20260508-hamoa_evk-v2-0-3ebdca3e4ae2@oss.qualcomm.com/

Changes in v2:
- Drop src clk.
- Fix typo. -- Konrad
- Port the code from Bryan's IOMMU, CCI, and CAMSS.
- Add mclk define.
- Use the unrefactored csiphy.
- Link to v1: https://lore.kernel.org/r/20260227-hamoa_evk-v1-0-36f895a24d8f@oss.qualcomm.com

---
Bryan O'Donoghue (2):
      arm64: dts: qcom: x1e80100: Add CCI definitions
      arm64: dts: qcom: x1e80100: Add CAMSS block definition

Tingguo Cheng (1):
      arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera PMIC regulators

Wenmeng Liu (7):
      arm64: dts: qcom: x1e80100: Add camera MCLK pinctrl
      arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V regulator and CAM1 pinctrl
      arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add DT overlay
      arm64: dts: qcom: purwa: Add camss node
      arm64: dts: qcom: purwa-iot-som: Add pm8010 camera PMIC regulators
      arm64: dts: qcom: purwa-iot-evk-camera-og0va1b: Add DT overlay
      arm64: defconfig: Enable OmniVision OG0VE1B camera sensor driver

 arch/arm64/boot/dts/qcom/Makefile                  |   6 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso |  76 +++
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |  29 ++
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                | 555 +++++++++++++++++++++
 .../dts/qcom/purwa-iot-evk-camera-og0va1b.dtso     |  76 +++
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |   7 +
 arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/purwa.dtsi                | 103 ++++
 arch/arm64/configs/defconfig                       |   1 +
 10 files changed, 975 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260227-hamoa_evk-2455daf43d86

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

