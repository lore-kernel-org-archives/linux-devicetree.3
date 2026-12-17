Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502164;
	b=T/vhyIf9Rel2jHizNeX1kftgNK3SYNCdUIdyK2ncu36NlLLomu5SiOhKZklJzc2lRlgj
	 kpR7jjznGpO3mIurET19rXwErc3/PHP+63uHn+ZqQ7UH9sVE7IrJ6mZI0cTRddg+s9T6q
	 Ym4HZaNporUAlta5tle6iqPuP5t0QkVBDcBRaRj/cDwSZsZDQbOWF94SAHQHd41haSald
	 +eVhqQr1BpuiMoHGnbhm1aeUx4MSBVS7rvbKexsD955OKspqOTESwG0PTRLQl5/gjYYMw
	 bT29q3yAxzjFzEjXcsSedrTwKBfSFkQX8PWlvC0smEyCxxnSP/fBo9CG5mnPVmXtcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=0tb304k98a9FIVE2pB6I189emf2qF0kqBj9LYgLscLYvuMUj7tf1PQXHwG78uqtaTqwN
	 xMYg6YmToHehSO3sVQtwZ0N1mILoK7O4TC8rLDGFR/zWqEZBULu59+pz/KeYscx3TkQTG
	 YXVb7NInVqdm4LNXj/y4f1/bSzFFj8M933bSbJkzahyUaRxsMM/0Ykt871uJYdn2GgMco
	 5sEs7Lmi+XqLqCy3d3zR+ARQ+imhnIjX8vGfb3BM9ogixomYc2OCnqMkpr0efrfutqZPk
	 f+l3InlQWKt9K5Hrm8i1guPs7Cx7bVd5luUsiaTLSulHNMShxA5UzvKgw7JL4PvHH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DSj4/Y4H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZtHn3T7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35713606A6A0
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35713606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DSj4/Y4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZtHn3T7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AKN71013133
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=DSj4/Y4H5X2iSdgo
	2CLDcDtkBgRlWEtezG3WN7SsOHfsFCBMoO3XHBFamzHMGGr4lQEP0ZKVmVL4FR3Q
	MIZt5FnDSK53a7kmTZSWujLPuJfaF+t2jcC3UKcyhs81tMnAqBy1/xxF8mK4Jzbv
	2PrdBOQ2Zf7K9zWZav9sIOaNhIxeCRxBgRjI/1xmeDk9GnSrfhSvKGyt+39g1OfE
	WEuYWYjXaonySa4qpKfR4Vek3rfuZIdB1j0EZJb2MQ2VltcMlDMafV0zZe1ZOwnr
	V0ceEEMbuy++FkSLLKI8hfk+1zfU6/x/mOLmJtg2qkcfMi7tw93sqweorZN24HrE
	fpdAtw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so69390185a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502163; x=1798106963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ZZtHn3T7hUh03iH9wRnRmFu4ylSY9jamBAt1woUXJEqUJAOzwp3HUiZL0uquw4qyTP
         kpOC4l9JLE1DVzTtYt5W5B7kfplCdu+R7yA6BJS6/ndKM4qI1OU5KmZ2rWU4/mAD42QS
         hCwGfwbzOjdSEoACjVa9rQuWZ7x25LeNSVPqrkyldJop/nRpQJqGvkrfeFswOS4WHAlc
         QnWU60J51rcxBjEr3TVh3dp1GwC6EZp8tfADiKkc2vkFa+xgyrg1jYwFHUKYGIc1LS1Y
         3qcnCIsd4c45fWgKy8ydQLBYdrGiHWaI+ZTPGYcL1fDdJXduLtyE6zUNWw2qezC834c8
         6Bhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502163; x=1798106963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=S38fDCX24GvRXKb3kUeWC/ScIKits/THehErhTaSp090utL6eYLYG092ce+okvYI4i
         Dt66GAz8Ow4j5HUL9yxMHayPkgCj2vJx9crRCFjH7g2SkSpawl8E/6WE4hLUKtgGO7tD
         uP35Qhod1S10q14Y0WUYpJo/M+GmP8qeSw70WlFqqbX0EwKAygun1ZUaBWqscRcdqjRb
         HQ+UVDv7BCcF1JU2JK2Y4lW+T64qdvz5nFdN7SIYvds8yaLNLuxiXhkTUbbxEc0VxhcJ
         m+8vGoNYQe56xgFOWCjuzjlCtau4KYU0WlFJ9Rkr8thoyvMIFLTL5/+q4j6h3KsL9ng4
         NMIA==
X-Forwarded-Encrypted: i=1; AL+hErFMtNFBJw9/P4SPCHUraikDgDMER7z+ZVm5OpFqcfVmPky2jdTlTc8U1BF6UjbK2chX+RCjq0X8Um3N@vger.kernel.org
X-Gm-Message-State: AB4q+uFJH9rXwq+t7brqAN2TLPLUnEU6lJh+Z3bhKXBXHAdz++3sLqnK
	eTVgPM93vBp4VbuOlfhVzOg0x91aaUd6aWB0Mf/MawYtk5cl+F18pwZ7ZvFVfKXBVx+1zuIlxCj
	rSe5HsFlCCS7GpTSyOrOkcbd7oiGx66CWmH7fumdcbNdpsHJ5zbTTclfWE5y6O/cP
X-Gm-Gg: AZFdTZdR+FwjwCWJSgA6hn/aTteyRtj7GWnJyKlLxMKOVKOdrDlVVoCnQV7lER5vGI+
	RBKA4uK4OIorsAROPe8IgmC1xEMtrTcpnCLyOdTc7MLmErP/EDz6pbfSJ+B5D/RM7PGnmxcizdp
	oGCct2+Cccxf5+SkP/Aw+EMxN6qDfRzdUyVmO6ZxMtLx/pNbg4PMKBT9WYvH0YjcaSydU92Q8k9
	1dwF75PHzKWwvZcbcmcsHD0EWEPFVvKxlwGNMXlKSs9hzlqOE0juvZiLAz+AaoRyUAnNjl6g8aR
	hw2LwPq7Rea/AIxa3vOFZYM3XcncMFggfGPquhmeByL+0xlLNwEBQUqeKt2miRNO/jCRvvVQPa2
	3ZuD4diTBT2oHghvfQ5RnlqfgIX480q72q+HDszNfEiYdAc7JYqZ3knWZLLCXD4TxGsQcP/jnt6
	2TDt8734hHBY2gpHElZOYojyb4Lk/yEavo4+UEDvuNCiPGf0NxzVUJLe8iXK9uh92aeHSXZ1ia
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222649785a.7.1797502162688;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222644485a.7.1797502162183;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:02 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sm8150: add MDSS reset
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
Message-Id: <20261217-sm8150-display-card-v3-6-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bylsPKc7YtfsjM321vvyNzwlX9bNUFRy4KXoqc9qryt
 mBFmX9EJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmsqWQ/X9SUv2hsOhj89RU
 I8oV7jcHf3pwzL7qhaJRwsmKzcmZm7mifylx7ckOTg/LVF46jXV+V5/6t5aozW+u/9er3LAqSGF
 3RmRpUNMcli/2pdlX8uxzerv3VIcoiK/sjHtT7u+mu/LMPU/GRM3zxvfd5lVOmD99sXWK9U27iP
 Q0rsl9wVUqhtJcnILTvLU7a6SaPD/67uQ+8G/z+pgagXPnKmrnr1xqPufmh6iXM79vZzzS1391k
 rX5hkepkiumq/O+nfZpvtFtkZs5DN0pjAnpwQaMoRYrejdpijyZptf3xMNa8G3j6iXfv79VOSmU
 krrcV+j83fT6tCzuZ+VX54hbrG+4pOg5O0HwU3bevv+qAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX4Qhgl6+6TTBG
 y0/qcBM95lF6BpThMT+nLA0wU2galkogMHpbX0Z1zgvYLyYqY6AZkGpbk381QR5NaoOYN5f9mmz
 ED1sMxnA2n8NC6926XtV/xrduoTmRcc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2Q8xg7354sCI
 j2AVDnWHHJyw+pIvF5P6RxeGG4b687yy1tH8USd6GUt6bzSdCiutf/3EAL6PsVd5xBJeu8tIfQ7
 Hmw5t8cItdgzl3/9mB080bwfFjtK+856sDCKKO6te85ckIFkg/qBLH+0SpCRZdGmW/Gi8i2j+jN
 FjAaS42nLuSYLKflAAdqRbXBJuzegXBtFBheq8eq6EBNck5dyk6bPEx6dUimwU3zaOqVgzhQv7v
 CTTnV1IO53pvWTRLWV1zWQimdi60gK2mW/qSHEgyhDVwb+FOXLpnqvqvBjxBKwz9buZXAPtU3hk
 T5KGLJuH7kl1AzTyuVl1qlCHjkYaiSEk0CZ953bVy4CQPgKy4ntQZi7KeiykLmWhmyQlOVYlS/B
 Wgf0i4Vkt9GbTvp72HwWIUuYH2O/v/nSL7wknC6hw4kn6VYxIXdCjDul5obMDxXYm1xg1R348Bu
 b99TWvHQwewkJt1Z37w==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4d3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 4OPSwIyTbcb17oDiCIZBFD1UyHb993Be
X-Proofpoint-ORIG-GUID: 4OPSwIyTbcb17oDiCIZBFD1UyHb993Be
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

