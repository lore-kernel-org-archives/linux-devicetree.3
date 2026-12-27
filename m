Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397664;
	b=uGqDHnAQ3lu6hO98i5o+VxoyVCKS7VhVlOQ/LsCkIHYseJ0Gi/qbhwHzacct5JQeDfBc
	 efQU+eh5M5orzcmG96Fwf9ZVyIrZsWlS8MBwxfima2sUtQsz92sAg2Fua7WaMepJkJ8n7
	 W1R6TLTSrhBUmRqyiVdEn1ymH3pl9yg3/bDwvezFyggwSbeNsojgm/D2Zdc9d0sIVZhgi
	 HhetShgMK0lAB6jbAL/+f1yIff2w4ZOCCsKmulnaeI8sl3uDvCyjtz5U1n4p+1d7nxjPu
	 ZOnUFtyHGxIa7XYBHzIRVDcuspzCSgYhbxwAqYOx3we62zcCDY4XcCt6g4CpjyP0WrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=;
	b=R0+hZ//zdXBzK8XwCyN+QuW9HlMW3q1BzZUnDNh5M1CW8b33IBT710jwPZzNzHn0seq1
	 6m+UIayrfXwlh7neMXZVFsY8hZKMxTVDvUOT+ctYExg3H6KhwtzroWV4YLJ4yAtncD4wg
	 sVOLFRm/Aea8i/2dOIWkzp856dnmy8dyG5KREF5ngL9gcTjy+AuPlKdyp9suvxz1xiBu5
	 Xym7HEdINVY1pEhSMUtWaD1+aHfD5K9jNO0/3YWgvbCPerh3zw7Lt6nT3A5rwn/gtAYa8
	 FI7lRARS2GOAAKp9+eAjZg5slg92asVB3eDdWBVlQeOajhEMrBjH1hxyuQadi3KQDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L7B66MrK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E22aCP7v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9161606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9161606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L7B66MrK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E22aCP7v
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlWmi693671
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BOv2ILRD9+/z3ePq8/9kvV
	lMUUv5P4Mz20URA2bM09s=; b=L7B66MrKfv+GXATNCm+nj/CkpHs8EE3i1LuE+R
	aJVQLMhGo4NHRhq4DEZG/e6x7NH263a9wtHOnzFpD0CsLjDVO36FtjH75qSmhp/A
	T8f66mPXu3Tdu0E56eNCkzhKMINijeRxk7hNjxe0yO1GnmsqhYUOCsGWkRSXZ3GC
	f249MgG1ySAr1Bm/qVrHEdmPLiQU3GZQTGq6MpUleDsZBEZCTcZoV5MvZuQmWs03
	O2Vh5Zn7YCKA7xeSOSQNVOCFerN4zp/pOkVVOWVB7dI2MnuD7bCw1pzdYfZ6KKAl
	ZB+zuv1GfbcL/Y9vV9N/gxbb4jLzy8CHcBZOmnroJRllWRJA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk3p3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593a2dso31248685a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397661; x=1799002461; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=;
        b=E22aCP7vwCvURXIVsrUPiQI6h1F4RpUbbW/GXas5osUhPq9O4ffJ52TmxTV0DgGYEv
         G3u1iIVO72AM0pcQ0WOYVbfY4W+luVCp4ROPUatR/7foC/TZhacmoXGcm4VrLrWIjWCU
         7us4dvMhkMT8jJSo8PSTAJLXevzXRAtGXON8ES+NldcBxYeTDaDdsGF0UBYOQwiw/4gg
         E5eDcP9iKRG13iy1fAh+QNEnBcl2+ht3C8cVsDX8fvHVASHvjpRy5IO45qvu+4pzZZ2W
         l4zqQsK3iArE7BfsU1Wc2bb7sbJ8sUCFJ6bJtlYvK3MoHfawdNzy9l4GoLXi8Ly00jjp
         dLpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397661; x=1799002461;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=;
        b=c6pP6yApHgxf768qA6bSp1V3E4N7JCZ5XonnmhDfGPIOdcbIpAvsZQXcdtFETYk/2I
         GK0RSl6pcbVQ0YjR6REksunqu+AM7lUfeCPm3hapk4x50qbvzwslqnqiUGTzJDpHeVmX
         1u42LqqhhIWAaGHcqyxs23RGUaaL9z8Xga0wdCNkEYKSt/PYO27BVMQ6kmk2S3fjo/TI
         m6cBQ0AiadS1sGOa/lnoWShuO7Tax9k9Pyzd7P9bFmihtFTeLpsY3ictmHC/amjP9Vlo
         KJqjW4YeFfI4rRc3KGE9AUOVAQzr5wS78DnZzGx74UbIKlEgQtNFgCX67YSRrHTl1sDp
         iIOg==
X-Forwarded-Encrypted: i=1; AL+hErEEObAD1cBPR1v7FoXn1UC69gytp1UOz4CTa5L2uwJQ3r6n0L1HC1Z+x1G8VhPq5bj7uJjWErGvcjbZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG+EOYy+nz+gBowHC+ms9DyK0IZRVI28CbHCRGmYI9XGXUZ7XOn
	MzDEGAw377+0wpK0l6MgYg81XZJFN7V1FQX4zNXcSlfhNmy4M43oo6VspS2S/PL4hDGvc+uRh5p
	XfoANTK86U34WEWxPEN1tm/4UuQS9jN2CMgjCKlkhipfEpKhqD53QSro2iRp/x9TJ
X-Gm-Gg: AZFdTZe3WIZPiiNiJ36t1S9htz5Bti6lfDRCPPDTox2ZdaNXnJBm+nFtmryTvpzLpdk
	QiMNGR2SWj1+gvv9pYE7liikKk0FHxRUyQ6tVsZh+eWaiIo5tGq3583AZGaNqnlSKpwE/aWch0c
	DmhtQuwtzm2wPrkz96s0+2XrP8KK4Hh0Tx0DonhYl0sbilul5E/11kvOOyWEO4L18VVggrW9W0c
	IUWng9O9BzQ1VlbHqDWXhEs5SoNegSLGzCSLh96EDJlWhaseolf7mIsOTXhZeCvKea1YncYo95F
	p/pC1p9O/V+GfUJLH5F7Tnv/zVaeVdNS6/Z0W4X7SeRx7GGiw1cyh7WoMzTzoGx7izsFRBQznFs
	jIzX1VGKUYrE0abKcadlXehzgo4wf2APmQtyx+I17TTam+H0+7dM5XVqRro2D5Zs0HR8W0gpqqv
	SFSec+bJM+CXP+dGp++uKK/0uhneaaNix9aw1gt6oytGcm+fxybdcf3qvI93LAOcgJ9e4c6liU
X-Received: by 2002:a05:620a:4110:b0:94c:9f66:c9de with SMTP id af79cd13be357-9562c7c8318mr3321562885a.73.1798397661350;
        Sun, 27 Dec 2026 10:54:21 -0800 (PST)
X-Received: by 2002:a05:620a:4110:b0:94c:9f66:c9de with SMTP id af79cd13be357-9562c7c8318mr3321557985a.73.1798397660693;
        Sun, 27 Dec 2026 10:54:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/5] arm64: dts: qcom: enable WiFi/BT on SM8350 HDK
Date: Sun, 27 Dec 2026 20:54:01 +0200
Message-Id: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMleMWsC/23N0Q6CIBQG4FdxXIc7gBJ11Xu0LhQhaSkFSjXnu
 wd6k1s3Z/u3/3z/hLxyRnl0zCbkVDDe2D4GtsuQbKv+qrBpYkYUKIeSEew7wUrAL6MNZjXw8lB
 LIliF4sfDKW3ei3a+rNmP9U3JIRGp0Ro/WPdZ5gJJvVXmsJUDwYBpQQ9k3wgBjJys9/lzrO7Sd
 l0eD0oDgf4SYkvQSChdc6GJ1lDIP8Q8z1+77lUBAgEAAA==
X-Change-ID: 20260531-sm8350-wifi-3b0659bc183a
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1928;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yjy4FRBcuvg+mv28bfD5yBVOL3f/QOUuEVzL1MuGUNA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7MLIC1vQgFIr5Syn2M2tVT1YmE1HxKvIsoT
 hL5EYB+kfKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFezAAKCRCLPIo+Aiko
 1ZMxB/9nfaACHgb8PkX+iqA0JfqcSjZCFum7d6SsBGbe8qPNVML+2F8lKFP/CMtG1DJjGP9tJCz
 5aA1I8G/wOZfkjNyetWXfFmVJBQdC/HjlVEoewRSS1/RGB7G9i+1BsVUBAwcoU/hl67QvOznxTt
 MjKzNo9EQRix/AwysZPSF71yEU69RWo1GIEOK07z3HWsTjI6ydT4Z7fu5JepbwHVT4lLk2QiHyf
 zYdVynVhtTbckCPtMBV6t5jDflxQDWUumWzKnBHoMzcrojeeCs6QpTMSyOzZyJTSgArZ+XAft8k
 70q+alOtmBv1sV2Gw+tp3sNg4X1t4W2pTkK5RtwNDs7sGvMi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b315ede cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=nuRQXBBwBaIi6AEN5JMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: cj9gAIJtejGS5yR25a2lvw2xA1DDgQ-5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX3ZsTkv/679Fs
 wAhcCogKHP01NsXTYMMEEiPpJTAQZ70mGs2zxvAzkLG12qCRl9uIWSA/QN339JM/5ZHrq2H277z
 ezHhC9RxbhZQ8U90jupUKl4oVzCef1c=
X-Proofpoint-ORIG-GUID: cj9gAIJtejGS5yR25a2lvw2xA1DDgQ-5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX5VbBRPYnI7D+
 q143boR1xe6NeY5kC60+aASfwGKrHYoN7cKGBXOMeG0gZtu02eRyh4i/oAXMMF5gRgIhzghk45i
 IW6KzEf2zqGJ23N7J+KbZI7mOPj+WDRRZnBfGOrCNaecIhZ6DPVh8Bs/0cG7xSoh51VhnhIyEjl
 PJQa0NRlF/J6o1+FvCwpTQ7OghV1NQrmlVZZz1rRsz70eP61AjWdQ0SxbzwoeKhAxkzT+5FVbB2
 LSl3A2i8VBezMh/f2jKQnv7tBN2J/7N2wwWudQQhYfuVoeuRN0radIvUoKG+5btQ96Pm5jRhKBt
 5iheABV+QtECMlSs7Dm+bqMBEL7hl090qR2WPTHwot8jr5JCquo3ff68TVSSeHdYDxEUk4CAURs
 xwyuKuczfIaW+CyEospKLIrm2CCEgebEv1Yfg/JBVEhy7zqQQZWCHqeDvj0/GcA/WWN5Pt9f5r2
 NIYNWhumNXRC3OigGYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

The SM8350 HDK has an onboard WCN6851 WiFi/BT chip, which for a long
time was not supported. Bring up different pieces required to enable
this chip.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on linux-next
- Dropped the PERST# parsing patch, already fixed upstream (Mani)
- Dropped the sm8350 PCIe DT patch, superseded by 23658da80a4f
- ath11k: added MODULE_FIRMWARE for WCN6855 hw1.1 (Sashiko)
- ath11k: changed num_vdevs back to 3, 4 crashes the firmware
- Link to v2: https://patch.msgid.link/20260608-sm8350-wifi-v2-0-efb68f1ff04c@oss.qualcomm.com

Changes in v2:
- Bumped num_vdevs to 4 to follow other similar devices (Jeff)
- Link to v1: https://patch.msgid.link/20260601-sm8350-wifi-v1-0-242917d88031@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      wifi: ath11k: enable support for WCN6851
      regulator: dt-bindings: qcom,qca6390-pmu: document WCN6851
      dt-bindings: bluetooth: qcom,wcn6855-bt: document WCN6851
      arm64: dts: qcom: sm8350: expand UART18 to 4 pins config
      arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip

 .../bindings/net/bluetooth/qcom,wcn6855-bt.yaml    |   8 +-
 .../bindings/regulator/qcom,qca6390-pmu.yaml       |   4 +
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts            | 126 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |   2 +-
 drivers/net/wireless/ath/ath11k/core.c             |  97 ++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h             |   1 +
 drivers/net/wireless/ath/ath11k/mhi.c              |   1 +
 drivers/net/wireless/ath/ath11k/pci.c              |  10 ++
 drivers/net/wireless/ath/ath11k/pcic.c             |  11 ++
 9 files changed, 257 insertions(+), 3 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260531-sm8350-wifi-3b0659bc183a

Best regards,
--  
With best wishes
Dmitry

