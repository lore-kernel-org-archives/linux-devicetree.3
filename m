Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105782;
	b=SAJetdfZRYSz2y0ZHIkyzwOVXtVgOtzOHZ0xKjI/G3HQY1IAZQ05V1UxC3k7r/3Tyvn1
	 1CoRCFhwm0Ryz/vcSDzFyGd9257LDXt1+edUhiNso/bCHalAmiDDNvkTqKx7DliC8d7fX
	 Ik7mQA6RBD38oH8WVdKXm2+0uLwW3DOHN0cHid6SMfRLz8hxcoJKyOx7h7T8IPj+YfN65
	 Y7DvIa7KHcvKdoOGrgvWv8Rla3QqwqQ7rQtm5E35cA9JbbSN4d4sA9rHg3YF+uapHmcyn
	 7byYMhkNqq+AsGRwK+ge78I8vvXGGUGyg6zQ4yIktGe0LqQ5JtS/Xr+f0fRjrqt2wpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rpZDaB1tVVc0hcapuhXAUg4iJ3JsUA1df1NMCseotVI=;
	b=3+DM1ligW5Y2abbWixOqXJTwSjz19xU6KwHERPXplct0sfCFSYLWGH22R1AjleWK7txS
	 +hSv18UcQ6yYi+im/nSVM1IF80kDVRSCIrcHFev0MYXgg0m6pTJ3RI/ggThahW1oVkEaH
	 wb+QIfFuG1IerWsELVgmO3acZl3aAA/4iRz8ygTqe0IZmo1Sna4IwfgGJMSUvJdzpee1m
	 v09RdqxOwOSTwAGN2yQid7H1lq850MGUbHG2yuNifXIIuQsJPU81Mpenf/ceADmTWnTtb
	 88sSXyh7QAu26V2fDlHwWS4NxLRM+vc6SYfezqbyK8FGLPeu274QvBDXAbw+46JUXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=geXuSpiw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dPzAUalc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DC2606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DC2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=geXuSpiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dPzAUalc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L0cf2784532
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rpZDaB1tVVc0hcapuhXAUg
	4iJ3JsUA1df1NMCseotVI=; b=geXuSpiwnZKBxGufulloYDwKR/AtrmYwhXe45n
	1udbgOP8fpZGFsIpwrno/BOga4GXgDwVDwyOW9gE/k7GHrm2mfJ/6NdRxkKt9377
	ePOTc5gvVC040PGjb4HGpqIuvNHxJfEROPp/2GQkLMcFdWEPzN7x6e2sZFyZdD3Y
	+Uv2mwS6umxP7Lqc2b+ny+InyS1oHCLu91CuvOP2CLBEv0q/R63eEYi7ogg1hdyJ
	Um7sHzLW8nhprEY4wQnHuU9Huipw4b/imllJe2w67c4bg/oubV14X+1HWGNyjel5
	xyxFzjuTwTEBLmxrQn03l0L+BBe6jYljhUun9gNbSEkChklw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx260e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:16:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so15385626a91.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796105780; x=1796710580; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rpZDaB1tVVc0hcapuhXAUg4iJ3JsUA1df1NMCseotVI=;
        b=dPzAUalcAEBRF75b/pFEsZgjyqipC4l9h8Q8B0EQxGGoS74fxBkWVaIRL+6wQ5aTKV
         1hUsIE0QXYU8TDCNSzr8+c5GtsllADAeSyohjAhuiFsJNgi1T3Q8Hn9w7wZ7SgPtW7HM
         ZHjsvfU3aACeOirkGITAm0kmMBK4m5r6qgh9q/hEc1oHqG4ev+J34pG4o03KB4IWSCKO
         JWSuNa9UATsCWKfMxMR90lW9rh2wMbE/sQH4KBNzcEw5gFbnDmOAXrAvhZL3ERfS0mmx
         GbsK6KY9vj3CGYe+wrwsRjJO/tEM1jLpgLRcetmyN525czKtCW1xALwb29PGKeCt5Qgc
         jDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105780; x=1796710580;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rpZDaB1tVVc0hcapuhXAUg4iJ3JsUA1df1NMCseotVI=;
        b=UAersUCrwN5NPiJPSQyeGzd9f6a853PXJxnpVocQztfk1SkB1zU3Uti9cYHXHcJoB7
         K2zqUmTr32Aaon56IMSyakwsdZi+jYzc4/chK2dCj20IbQ1zCHaRynRF888jovLEPI5J
         sbVUUdTF43a8t1jlaJe7egvl7KXjDfPTRLAGaMH3e2MokKKjyEX5wy0QWEVjE0QFDUBb
         foV3YBGw43Grk3KpPY+Oh1LKWr0u8MmdOFdpXljW+R3MB3GMle5YZ7ZgHjCxAwYlbiRH
         25cZl7Xaxr5ZD28GbmzN3UVytxZTN+z5IytrzaiQKSWBfobIpsiROOIf/yEi7EiMA0Qu
         YBpw==
X-Forwarded-Encrypted: i=1; AL+hErGnhLxcDvPztnywDituOBQF77vxPnzkPlPJn583KpvttZO5/X1YDfmGFgw60F2UEFtkU3YQwd7d956k@vger.kernel.org
X-Gm-Message-State: APuU4Z88vi31CK82bJCpW1by08mk0Td1DBnmbMWfErSQyz6S6yag1ly8
	NeW8icTDqJ0qJzBlTOYddaOF9w4IsaWpz2VDTqKuYyyiaIlWu18SYyHG5mgP5QIIxmEKkoW4Cvs
	akUcGr2nRzT9SUCm5hxvG6o51kRU8m4v91e+w0Bc31UxPYFkBG03R4v673GjToMzM
X-Gm-Gg: AZFdTZcWO5O2LCsVqjnFIbXxC0r0E58iEGnxuae6AoU0mHwDJHb4eJGZP/QNzDtDiTj
	OVnHcaxfiZRhGJCGXxHsZHlJxoMw84Y1506IzruyFcuXuwv8UdyoVhsLnCf0Sd3YKdW7IEGAxx+
	E5ANjEftLqmXwUhUkE9rs3i2nQy3xHtJKAg5Bs30LlHfSPKgthW77by4wn+ZEr2aQpiVfaM/z0c
	oH/EvAYGZSqOYfPC8pJsiRsVGNPdanOhTOo5NnSNiMTIyfK82Y3wIpQ7vWlzrASHm9WRqksKXbp
	AFOqolsKck3Ydj/3dW0JbwgERsjrnL+DIQJ049xa9do7SipCkzSgbR+PhDrguYQvT6m8WMent3w
	2QcBecWNPnziYke0fEystfzKD/TmJ4bhsGtAbKF2FXxBXmIYhk0CRLnYl1aTFcs56Vcu7TR3wOW
	gRsSoDfW2SmxAEm2rkfVWiAELoL0ZhVJYIbAoR+s+aIg==
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b41c8d9224mr35095252a91.10.1796105780465;
        Mon, 30 Nov 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b41c8d9224mr35095225a91.10.1796105779999;
        Mon, 30 Nov 2026 22:16:19 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm56886662a91.2.2026.11.30.22.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:16:19 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Enable WCN7850 on Maili MTP
Date: Tue, 01 Dec 2026 14:04:48 +0800
Message-Id: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIFjDmsC/22Py27DIBBFf8ViXSIe4ZGs+h9VFgMZaqrETgA7q
 SL/e7GdPhbdIF3m3nNnHiRjipjJvnmQhGPMse+qkC8N8S1070jjsWoimNCcCUlvJ+ioK1SJAKi
 dlzYAqe5LwhDvC+ntsOo8uA/0ZY7PDgcZqUvQ+Xb++gZVY8Jrph3eC11qODdPYh0MdaWyYleC7
 8/nWPaN8cEFs/Naey3RMoOwVQJcYGqrUQd91FZK0GTepo259OlzOXPkC+xZZX8uGjlllFvnuGN
 qB9y89jlvrgOc5spNfRbUKP7EhfqNixqXiFaLgF4Z+Cc+TdMXozdxQ3IBAAA=
X-Change-ID: 20261023-wlan-bt-52fae6bc38fa
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796105776; l=1400;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=khYwl6xmuEL1hLPaqBM3YsW1ksf48UiF8mgAVYFe6gw=;
 b=NxTWtX/zJZvtenzHOaJLnNNMlVT1yI82+fjXORNiXmQLjonJeDRU1h19fZ/6Awx05mPoXg43X
 JsH8ZIrk2UnA3FjuIO1pIG7O/E5hZkRKOhkw3YZYgWL/2okR2uCWzUX
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e6635 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=XqM6fmMeuTKhaR3Fo-8A:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 9KD1cCwD6N0eEhS-xWCHRBEChR0gco4k
X-Proofpoint-GUID: 9KD1cCwD6N0eEhS-xWCHRBEChR0gco4k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX4P32m0E1eohz
 7FMWcjsxle8P9/vQrbNs2mP5iIOibLuBzy5+uF7uJ9IaQvYoAesIjlPt7xZRN1okS8lmK/+E2Wu
 8RKXfdEWDZiyNxAQzpcxTMtkgbTARyw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX5ueqV8EXmO06
 ctgqd92umlozSy/VnIIokfjiUKCyvEzvAA7HWkXnjBklKLKbI7P8gPBSvoleeSXwla/6VDR6dWm
 pvSoJgP8O6tyBzbhtFJRxf3f1IoRUvEx7D74O5mOIqvZ9lSVuirg2C/2pib/6XmiHRyn5f9+DEz
 MGBvvbEEU0bOQYCT6xW0pSp/S4eMVXI5pBIE3/JHv+sxpnRajYow6zi1sq7WKVsWX2/cBrttMC8
 vdEagfPKE051GLfn0SiaiO26VJFijiJRqsNrcwqVUE3tx59w63m5WkOG3quYTPBGIq40mCqpOxQ
 X0xt5Qw4qGHxNIil+rHHn/5nWuBVvAMzLS+K56Vly/X2hO1UsluA9hSTrxCu7IQgPSDDY9ppqCA
 Hz2xf60ZxfJU485H2zKdB6S6hblW6T4Ms9hB6h0xBGQZDSNiAdOgVF8QYEECMNZnP7Z7I7tGTnJ
 umLp58tfe7KFcdvk/MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010024

Enable WLAN and Bluetooth support for the WCN7850 on the Maili MTP
reworked with the Hamilton module.

Patch 1 describes the shared PMU and PCIe WLAN function. Patch 2 adds
the Bluetooth enable resources and UART connection.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
Changes in v3:
- Dropped output-low from the wlan_en and bt_default pinctrl states per
  review comments.
- Link to v2: https://patch.msgid.link/20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com

Changes in v2:
- Reordered DT nodes per review comments.
- Link to v1: https://patch.msgid.link/20261118-wlan-bt-v1-0-18bb1b059a17@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Yijie Yang (2):
      arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN support
      arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth support

 arch/arm64/boot/dts/qcom/maili-mtp.dts | 119 +++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)
---
base-commit: 7cfbf79c66c63e807ea452abf0546e6f6d6833a6
change-id: 20261023-wlan-bt-52fae6bc38fa

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>

