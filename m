Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340674;
	b=rkjtMHOWSJD84CHLkCYhGneeIlscmK7fkk1/kuJNnJdSKm4tLo6fBqBQ+4QjNf0sYDcC
	 VCe/QQTGSBrgzH1E4L8pLeqVYzEU8I3LKzt2biMCo7RxHq5qbq0Y64S57vA8WEYgtwRjw
	 s7k3oj7C/BsVWp9E2jEvAQdXAQ3ZJTEkJSlkT1VHlkocYNNBZSVLCnAoC9+2tIUJMYUUx
	 RfakiW9xOdB9sL4h6DezlO6u+EN3bkcbiVNmRmPhhmTKINQfKZYXCK1wOfKLpGpZSvn5H
	 0362BTg8naA+iSbsVIMFQbn7pHv/c6Lf/rUQGjmcHTeON8kZCV+5ZkhxVI495eWV1ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
	b=XHEsL5muUuKEv7b4ekuJKgOikqVBCVUB6JuvrsA8y/7++4C8/s4fb6e+mKN+SXH0Ekh6
	 nUMraooQFmXgzm42rsAq6hCSowYFu5EfCwaCxTlVBNnQfg2BCc29InMaEF9ZQeppHhrGr
	 4SVguKpy/QZv+o/TyLefbLEtfb9dNh/TKO45prDSjO5oVodkIfJ8jfrBmEN0W0YQvBj1/
	 xNmmBp+92xaCMIRYcb+N8FWkRvrT9UlFIQb7Fw/y6vRrHXoQQzbVaU7KClnR02IFj8l+1
	 NAvHGWmiuD6Yw2HyoUCAi9hDunp1pOSfzUPhwmiMcLxxnCmeMA85ZBAyM2ANcIrSG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1LpKmVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Opt/OZin";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D83F606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D83F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1LpKmVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Opt/OZin
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qon469255
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QJnxGBI9Q273SFDhcoMM72
	uw4OVFSdrn0BhUAmNKfUU=; b=m1LpKmVQ/vXh5DLHVMEoRsKJquAcmqHzJbdOGN
	O30yakD1L8/xXRPtTv3dfns/xnS4lv9IgQirPGzyHosreEv74zuSuIYdLlTfmkli
	WjnO00lw1tKG0fzlNvMGpjoK7Diq914NrQzupWP4k2euNxuh6fH6ioBJ/Y7d+Dom
	vYfeg+mrPioUei3N7/1eFKTOhop2YZVT+mYn1/alIRabuDMntFLKLh6uu/mBbOzL
	oOxBPh8xQ5RE8bDGWtgYEsYLCJh/4dp9vQsMiZuUNKok5fQCMRht8eYUN/OQjZbE
	fmude8ehLyA3y4pgehJh0kQFj8b1LOT9h3xyQ5Ny/ICSQF1Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgshry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso844738c88.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340672; x=1797945472; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
        b=Opt/OZinImPxrFIVlb0SNZAxT2RZCKxTu+BkcUUszrp1GWrZy8x2+IM2MkWwPnbyFa
         h9AWhPUh3pT6keOmVGZOBYnsHVd0ktDVz1joatAd5owpjZYop5whyRgE1uI2bg7AmeZE
         Vi6b7OiblT4yV6f8B+XQ59a5kI+IZwMC2eHINLPm0+9WY5nER81xcx0jI/dKsWJMqOnd
         xymmVgCwP2qz3wvooBhLIRCV8KcSkj8Tizfh3rmcdfpuRIeEFskMQ3PHKeI8fb3n59TO
         9uxGfNtTrapGQQNHgexzM9PN+VumzOKQfa8dZc1N6FLtXBGTdQ7hyQsHb+e/SOy0BzfN
         AbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340672; x=1797945472;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
        b=j3D6vGiDTLpovnJXZSrJbAc+GpOikDLHX/gamU86asiJVdNyFanI7Ls/wO/fPML8Av
         ilW0wPBs2jzQUTYGeiKOtx0jcX5BniSdo8m8CU/PSkkPb1LunKrhrDU6fyDIhtwVyoEd
         lordWF4BVqsXd5medIIhmDo+oPSQG/y7aIkq3MTde8J+jzDM/mETVFuL16M2czGAWedN
         R7CMlrJFC67lXVwhWOOxeQwuDlIJkf7UGXu4Vo/GQxnH8F3Ub+Xh0cAj5pdc0LGYc8Jo
         KVAhUoUi1Y6dTE3/djL/uFFGW6o39+eH4fru4s1RX5DlsIOja139ihoztaNjqQXaf7Ut
         EqLQ==
X-Forwarded-Encrypted: i=1; AL+hErHMGamdSTIktuFKpLhBU1V95vgvItg7JFBVCWuJZ3uVAlxO0PFdIeK3ziDEEecY0gyIB5wb7sFrZCXc@vger.kernel.org
X-Gm-Message-State: AB4q+uFqTRAaKMA5FLOzxTNWZtCOcRMIL/o7siMQqP22IYytLlquvucq
	OezJXYqBLaabHWV9zarmJoOf07u3N0NPZ4xj9mDH8lhr70XYZxEH+5Lva16Yw25KdN/Sd38eu/R
	tqkjdilQk5Uv2C47rZywe/1MDBnDM04LzQ19qlxbOQjTN2QUDIP0f2NlMpYdykIEJ
X-Gm-Gg: AZFdTZeXOVEK80zPm2956Iu5YWnI77wl+wYf53tYIVRbSJ3CJ/fhjtr04CCEkRCmBgf
	dBivqDu+ZqBN8KyEBMznm9Ei6l/GoKIwxw8mabjwJtcsuSEI+hV2YF6EXfJ0IE5ssM49QdB8Ccu
	1YewVi99lhyXzqvEqesLh7Ml1tCWTusuPqiN2Mb1R29h/PVXFzqKMfY9FmJQ/S/pFEW78sWNRo0
	eCYSroTjFiuU50BWBoGG+HYDt5Jg1CPp3DGTwFFdU5P3KXuyDng1SW51QcIZPNAU5ERPj4Id01Z
	OF67t2uPdDjapHqjxs7zh/oTMQ57/3NLNauEzlUQasnrOpyTDmISo7gCMXQJh/GBI73g0IgKaaB
	HKed/OcLli75IhY4ITGWJgzAasLECmQ489czibZF8w9GimEz4OM2ZUyd2tgPzbnqmPLkSdhrbVL
	hpSSiZNaKP6JXeXWNlPrPrAZrOovvZSNpsHE78
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr7230983c88.17.1797340671602;
        Tue, 15 Dec 2026 05:17:51 -0800 (PST)
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr7230936c88.17.1797340670936;
        Tue, 15 Dec 2026 05:17:50 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:50 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 0/2] Add Embedded USB Debugger support for Glymur
Date: Tue, 15 Dec 2026 05:17:47 -0800
Message-Id: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPs9IWsC/yXMQQqDMBBA0avIrDtgQonFq5QuNE7sFKthJpGKe
 HfTdvkW/++gJEwKbbWD0MrKy1xgLhX4ZzePhDwUg62tM7a+4Tht7yxIeUDNMS6S0PngjQtdE5o
 rlDAKBf78pvfH35r7F/n0PcFxnPOzDSt2AAAA
X-Change-ID: 20261208-glymur-eud-support-6cfc16fa7f74
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=1538;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KGvi+2s8ddt45PT6NqOH+jlDPLUrW8eKEfBcfxMElkc=;
 b=xKk5/+8OGIaHgCAaB1ABWCor/jdJPcH0Ln6BrtkbTTLFyUm3L3WgI7DGbbwQefUYDR6KY+kea
 QV55KAtGOlFAkSILqqHAe6KflUiV7zaINN9Etg+Ccw04Q7hpmXHb4kJ
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-GUID: 0pWOlJmSYChoxikwZkHaGOiDmqSFpFPE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX7DHBBHXGy6c8
 6V2mMSBPFhLdUrKAg0iPDYEtusgEnxGxKKffBSb8E+rpVVexWSf3oeOIrVXfZli2WEXPFwB2uS/
 s6Vf3gLDs6/6P9rTz59FWxTSF7BjAjU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213e01 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MP1Md2bbZW14izTNhqoA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX2k4FnRPRJct3
 0c6crqNaSgf+rpD2XcJ1uIYCLDBNGZa6EE9AtxdIgOPQN8Ya4+WwMoJDTBrPJJUcn76bZ4C3t8N
 WQiYdvmlJh3tsXPTZoamR+OSag6gHxFYMRpE6GFHAebadYx6AfEp1hnAEfu7aZGC1DVi/FpuNMD
 aXMreUk7qiTyuGhdLBxnNjKwaCo040WCEqwDBavD/MzdBC1Vb0S7gvd2wLEHS3LEppHOco7ry3h
 Bij8DPM9NxSUKHa2lrQCcf+Kd35sHnOUYLKvOs2Vx98H9dxHbgqeDtihRI0aFLR4BpzY5FbqoXS
 vgsQpjwYcIOhh464RFiMb9Mig1AAnkmPTMhCMoowoRlxBIpkvn1iyheOUTCtA5LvoUj3J3ZsHSY
 uqs2kAtRrJzW8qoUJ7EZ3iP26ooaHNc9eK+TcVBzcL/TtYhkFRdqZ03gwY6P4cCM3rR6fujogFP
 0hlSRYiJk3g4Yjshalg==
X-Proofpoint-ORIG-GUID: 0pWOlJmSYChoxikwZkHaGOiDmqSFpFPE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150052

Add Embedded USB Debugger support for Glymur.

The EUD sits on the primary high-speed UTMI path of USB0 and allows the
SoC to be debugged over the USB-C port.

The series adds the Glymur EUD compatible to the binding, describes the
EUD block in the Glymur SoC DTSI, and routes the USB0 Type-C connector
of the Glymur CRD and of the Glymur and Mahua laptop boards through the
EUD instead of directly to the DWC3 high-speed endpoint.

---
Gopikrishna Garmidi (2):
      dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
      arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 15 +++++++++
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 10 +++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 10 +++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 10 +++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 10 +++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 10 +++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 36 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 10 +++---
 10 files changed, 91 insertions(+), 40 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261208-glymur-eud-support-6cfc16fa7f74

Best regards,
--  
Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

