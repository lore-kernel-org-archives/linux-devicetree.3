Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288637;
	b=5Y5xllawVN8wEUkca64jbzQWSr5faXQ3q3Bcp1ecYqdmiyQ8ejX8dlXsce6mkMN3cFYV
	 vBIqLY+ODXZobddz7+pAoPWvKXX14mHopFkGLBDzH7hftxjBMFD2d8yGjnGNkUuF2uH3S
	 80Vo7lEX/hCNIn2PtrNIW0bBJnrHaIAFvFq0A0aS1CweFje/3LGrB6VrtXmpUzH7A4+JC
	 xKH8h0Q+8EuP5RuMuGU7t8ppbohYTRuTqCwHDvr5GiyouWEoNCc4hcBo/55g6QBgYip6g
	 ozcAy91ZoGGhvDBRk8uKCYbH6N/HWH7nQ5PKaaggP1z/4gm48Pu2sUGk6Jq3hqvucpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
	b=LS9/r3NQMq/T6nx9BfF2ZF2UhenkydRQIquwjJX4ve5y9KLn+4usKMxD0k3r4OeHlSWX
	 IHC0ukErkIWzaAFy0Rm+zgshaZwbNSDIfpwzWqV5C6jp0gXD1BIgJXoR/krNgJJvMO9CZ
	 8y8iELLUVTUOvmH7o8j+40u4woUV7Or/0qy0mxRnYQncL5jter353kVY9+Zbqtd0gxoES
	 /XI7qN9KcW0omj4oYH9mMVgimnvdeTIj6UxoHo1r3rgdj/dKEux5MPp9SHWvzu/T/JWMR
	 z6TN4725k/m1sXRRG0SMFjlC1S1+B9Fs8IjE+a2ylJ3bRnGWcY/LWwrCo/ajja11FoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7DLLOi5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C01606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7DLLOi5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jwkt4058576
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 09:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DFpeJ1EVY1CzqppHFcLqev
	R3js591D4Y5RmJCIXfIcA=; b=EtHDuspNpky9RMheWdYax7x4YvoHddUR1SrUo9
	PnpayLXnG15J4RsU/9z6J9RZOw9M4P00hXvER1wmL9b4ebqRTLG+FDpxjNGS1f5M
	ylismtjYkuMNNYrvI1hhvsTZwr7ZFJHhSu/euPS4aSjd7oxWFed+pa/QIBNHarRX
	klGvkBNAUhzx1VTVbAc43Cc1z6arKmeU/Tkyugyh95+UmUP/io3YXEHbVrEMk7LM
	0mJytFP+iblsWW0TdTXrSpb/SeCfPlXUk/0ZegB2/gO7/oZmugAFyH8IDUYrK/PL
	twKCt4wga2TqANACIlU0k9oWIf2UtHJa0zpHJtRIqoYl/Heg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgqvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:03:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so1704162385a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288635; x=1796893435; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=E7DLLOi5ipkgAsn/vKDNXlmbdUjoxDT4KbyCu52goaK17rAL3PMWQlWu3s08wRQIZt
         7vaJ8HJx4x5wiA8eb0zjHXPPRAWrBXFYvGVdO1JtY9wbbZBtViKFBg9JyH7gOTRmLbET
         zKzixy82MNeRFHCE2Hu8hbT3LAQIlfRxE6lSK5ecHi4tHS8qCt7q/pZ/EMMHbFbxWcKF
         0H+KZ3OCEgMfAHPGCh9yO77GcwyIDEFXQtXjf3nSTc/obknwuvia3BesUfg1x/pe9lHQ
         sqJLz46dajvwd+9BJpYj8fVPwzYWiSMqUKIpRJ6PfusrhqCovDJ3TWX967SV07ZBq5Sd
         PPGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288635; x=1796893435;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=OrktTugzJp8D2jvFii+iILh0sRvlHHEwM1xgX5GISNN2uXYU6QzKvfjyfOO4BY/0KI
         k7sx4VhClbXJzo4KhmRfINNbCe0o1yJgRwCc5px3Vq1Ka/CmgTAaxIdYrRBm8dj8+1UY
         eD57axN2VDeoJu8lqKk1W8xuzMsBW+aSPdDiN8kVhL0SPbsYa9epbO+xDNo1yK7n3FOP
         3rPxKLNCu+2PAZxVu5X/YAGRGdZCFwlVoEWO9jSpKU/akqkjPucsroiDp7T5lbkws2Yt
         ivWCuiBi2tCKs5svAbnbhQiYtJYjbrm8AnCso2lfCea++79EB0ME1TqJVK7Lae7NXP7p
         MEBw==
X-Forwarded-Encrypted: i=1; AL+hErFqdlzP9P2FPDZJWEXqxUEiH1xG7OrWxBRHz3MrweinOtHqa8tSAD7x6BncpQUJu6YpGs5V15qh5GHX@vger.kernel.org
X-Gm-Message-State: APuU4Z+8R7gY4xjVYmLMV9bgBI3NR9nW1aSdgv0KNWRuiESucDPJjwFM
	GlzhQSXL6bhva4/jMaE4AStFyE+xD7BNdcCFuQ9VInN7/qxZLnvgLvklqtLMsChOCg8EKXEzxSQ
	VouaK2eU1sJo5tF5hud3VGKPdu6dl/Z7HziirT9WjF76epPxdnT4Ul0R7SMAk/taropPIU+G8Af
	M=
X-Gm-Gg: AZFdTZeDGFT6WzeSnnqlETVLeb9EsEsOnNtk3m7c9fuetl6jeQdSSJzQMnINm2Olv+9
	L68Ee7RObbw9NBTsE7aXdzMwfWABGTNx6bafFqvDu4XpPgYN+RhVORma2TLPjoY2M/DpqQzuNj7
	Qavy/b//FwHDFHXoXYRGF173pAQUrFBPe4jeOaG6+ySYgyK3JWJfz6X++JcG1NCWIQ9XjIjAJyZ
	IhxY560Zjt6o2ERqkZ5+gTimClffiNYLDkLIuYIq8m4iL2jBztle50oHBrQ0Hs0XLQlOUYzb2ZT
	WGDq8LAwoSdwK6l8YfhGPhXewBMW1y4YrFfGLEh+Dohlv8UHOxXBKOCNF1MT9Hh3VTm6ssIfowA
	xwxg2TpGckpqeT2T5UxAikj4O7+c8YaW9WudJ3YsiL9sEUfMwWOxofg+YxpqdkhAWEXD65KxF8g
	YVrrv4A0C/o5TzSaKjOQcNGSat54um4s2OLTACA+YLWw==
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876141285a.1.1796288634826;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876134885a.1.1796288634119;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:03:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/4] camcc-sm8750/eliza: Declare interconnect dependency
 for TITAN_TOP_GDSC
Date: Thu, 03 Dec 2026 17:03:34 +0800
Message-Id: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGYwEWsC/22Myw7CIBBFf6WZtTQMfUhd+R+mCwRqSaRUUKJp+
 HfHrt3c5JzcnA2Sjc4mOFUbRJtdcmEhEIcK9KyWm2XOEIPgokdEybTyWrPJvVnXtdIgl5PkCPR
 foyW9ty4j8ezSM8TPns74s/8qGRln4jgY0Q+2aZvrOaRUP17qroP3NQ2MpZQvPR44Z6kAAAA=
X-Change-ID: 20261118-camcc-fix-5548d108f801
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1959;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=Mbhcq5qyzpt1sGNtrKEchg2Q3eDZUIYm1WQ1CcMESbw=;
 b=t1sNvpS84rvwDt8yGCEqpCZ0RlL2I25w+kY9vgCsoQiV5/e32pE4/cqoa4pQY8P9Vq+RePAtw
 eebX1B+kNL4B+qA1LA5z8hIUJxcLxVlC31OQh1a5Sn/fixfAtPyqitl
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX7OukEX7BHf38
 iv4w9MB8V9FEQOcNpDeklxhe7BKvPdc+ZQ4BdbPCE4U3DfSFv8Q+LeeQqqpMVdBc1HDkZpvZtWO
 yKJMxg4g0sPiIq65wJtYOw1kU/AQvJ8DMy77GePYeXMJirmmfgplfkQtB1ajQcVcF/YiCK5nnEC
 TaFuHTtI+1w1mDoERsgmG3RYd5QvvrzcLjO9v+s84ENuACyYEs90dTeFub6p37Of5Ff0/jBB3Cp
 ihdI4WS+0ex9reVOOeOO6GAndKSDlh0Ey/hBAXFFfdtxLj7FCGlJZRVU9OAKWUH5Pb2p6RacrFf
 26q+E27wezorhFZh8wCL6ljmm2n/KRlqD8o6vgsakjh9+PQ83gyR13PKLVEDHJiSsbQkqxGa2bR
 nTq0Z5U3lF2+uLy6WfGSujIXvkArsELKDiIN1X2avpJV5+AB6g/QUnRexMvXszn+/n7+k78nJo5
 GTNVCGnzJFyStiFQ2qA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX0ZvYuM6o1P0B
 h+TY/ds5USAr0jXsvNpFYoGyKGjXSjthBUiS/Z1qA+eSVFuHY402UPwuzxeuZxy0PNKncYqZEOt
 8Xlsznpdgv8wRMWeqUA2ty7HqzQsM1I=
X-Proofpoint-GUID: fvrHL5m8wMrbPFatO87oR00437m7KDKm
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11307b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=7Pf2AV-a0Mu3ELrywaQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: fvrHL5m8wMrbPFatO87oR00437m7KDKm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left without
any client vote while TITAN_TOP is still on, MMNOC attempts a power
collapse while camnoc may still be active. The collapse then gets stuck,
and so does the MMNOC BCM, so any later bandwidth request through it times
out in RPMh:

  Error sending AMC RPMH requests (-110)

This can happen whenever the last MMNOC vote goes away while TITAN_TOP is
kept on by another user, e.g. when the CAMSS driver runtime suspends while
the GDSC is still held by the device link during probe.

Fix this by declaring the interconnect path on the TITAN_TOP GDSC itself,
so that MMNOC is kept voted for as long as the GDSC is on. This uses the
GDSC interconnect support added for the Milos camera clock controller [1].
On Milos the missing vote prevents the GDSC from being enabled, while on
SM8750 and Eliza it shows up as the MMNOC collapse getting stuck, but the
underlying dependency of TITAN_TOP on MMNOC is the same.

[1] https://lore.kernel.org/all/20260501-milos-camcc-icc-v2-0-bb83c1256cc3@fairphone.com/

---
Changes in v2:
- Keep the SM8750 camcc DT properties sorted.
- Link to v1: https://lore.kernel.org/r/20261118-camcc-fix-v1-0-279d269e343b@oss.qualcomm.com

---
Wenmeng Liu (4):
      clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
      clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

 arch/arm64/boot/dts/qcom/eliza.dtsi  | 3 +++
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 drivers/clk/qcom/camcc-eliza.c       | 6 ++++++
 drivers/clk/qcom/camcc-sm8750.c      | 6 ++++++
 4 files changed, 19 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261118-camcc-fix-5548d108f801

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

