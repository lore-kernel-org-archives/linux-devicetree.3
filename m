Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402612;
	b=hsr1mHuKjzyZWEnZtD2y/d6fTVvZrbIxi6ZbUFLgjdWNGRtbMD908DBcOj2vV/zYnvZy
	 dd2nXQaUx21Oe7gdSGBJDt4Tig/d5g9rIKXwLGz4dX5ZzkgOpPIEikcBPzKm1H5fMcer+
	 KKPFgLoesRF6yunn8SgH1qzkzoMuwr3pffdArusalyCwLjIAmUyCGpdu1ht3766PBAdSY
	 cHGKJTqDxcu/FBPPBnImLAtkBwb01vAPUSaWYmibyXgUQlNtYZ6dVkHi3Qqq0P2w9tuB+
	 EuBJc1Q0RcmEKs0AbvgUizd0yOZBIb2VRGzJi2SFEIU6SIVW6uDi03ZiTj57+8cGwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
	b=OIwA+VnjJO91gsLn70haEbOxYvmbfKT1vbG3f4xQ2BVYNoPRVAx7iyAgTNKZYrg+sdIw
	 QscR9z61fuTNmaCA32lBOV7iu/msgGkS0Ipq7yHY3JTdb5l7/8ykxQzu9qhDtISWVU/l0
	 ng0GtwVm4aJtKdqPLiA0sLfEb03g8AeLP5pbELp+lG9B40M1bINCR8iqH+S+Jbt/RdHlO
	 RwPlfxHfOSes9Oceb5AUN+GzDsS8+uhfP/S2BpsHyjQOk+kFUED7qkkpAaWdr4MHJZGk4
	 Xi47QsisYq7oKlZsHa1cNvbuU06mzyTrTbLLkZ8V4fJ6zITfKtxt7aZfdxsr4GepiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTNGqywi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IBJM4mCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CEA606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTNGqywi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IBJM4mCO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK0qNi021694
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=; b=TTNGqywiOJTOEYPI
	rGXg4a1wltuQDucQ5IJVeTfDEJEvzWgCpa9E0bPFC/r5d9sBQiKc5E3xrC387yUX
	pUzAkSwqqvfTGduqQk9TrRj79ale5Snwbl5fLv5oWbZvDSy4POQlMZL1K6Q+6RBs
	HNcJ9d+D8ybdv55aPdWMb+xmmk77TdR2cS2Ve4jFK7PPWflM4Zy65eXdvG+GBqOp
	0Agc88olJkw78z4gFA6kOusyXGFudIgDvSWHljx5JHPhC6/qq5g2wYr4vb1mcRNK
	LmmGgykB2f0GSPF/FDq65T1kdgUC10a1xjEJJ6TeHqQ2vf21nEhknykjmv3HoEF5
	snO57w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tygq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9267cf59cb3so11173036d6.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402610; x=1799007410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=IBJM4mCOKuMMlMy2PX95fqVnFKPl9gO6nxUd21fS7vDihaftIU9IHp3XxthXhqbir0
         r9+qempe/YeoQeeBPWF3j/dy+3mgiySHuSKSxNCZzYRTwai9d5DVHTQfIsWMZA9klcxW
         A+3YOmqWSRXrH2RTP+ZmnKZpo8XHrOy7kyCDG7YNasj0VUzd8Wzi6VO7aZjILp/CnzBk
         b8vuUfkYwxjUlVmTAclfXiBX3bOXYo2upqYhMkAx6ixdQUrXCfXciT1qR0YlcPQS5uHz
         FrqFYMgPYSYqH6KESM8/6zXScnOpWeWrQja0rGss9SdIv2Xt9ADF/K9pES/sZY42y8gv
         41qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402610; x=1799007410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=NLkW4BWei0uuYohHHPIx77uGHCAc4A69mulnzrtQuavHoo2sDn/Xy2mjMBGZAfBZJz
         IsZQ7Ss6ZQSVz9oUtIx5bt4A5cxY8nVdRG31e0HHGIyFkmXoHc+CJiX/AA1j9+2lWQQk
         WUQjUXA4QDmQpTrrSvaNSw9YBdEKgTWjsguiKPsVGAzhQCEU+5SOXiSevrHm2mS7REf1
         xuY7C/9WtD6jDluhJMTPIMOsOGuEZ/BGmDv+R4oIhwvGVNZ81ykU0w/K+C0FB+PNLEN6
         eyJ9kNiNyUQh9WEVraMoX/v6NCZFyuhx7VQidpW90wLhJdecvnC+vZA7QOV6ZDzJVpVG
         Jbvw==
X-Forwarded-Encrypted: i=1; AL+hErFyjJPkWreTxGx3EcVuDUjhkhL+Cvu1uPE78n4O3MhOaxgcQwxH1WLGrTQqMqFCjDRtS80Y+GcBLvHi@vger.kernel.org
X-Gm-Message-State: AB4q+uHobFwH1l907c8a1v0FPybKI6XYdMF3CumnyQhfLBmMll6/CcV6
	kbkYd43CDdRTulVeEYhU679XTeHAJ5pB0tt86fAgVsx7mBwriHyKSUrm916KoaTp8cci7RULC+g
	DCc+8NadpVWQxXC1+XVf6oqKokaMq57GiUAwlswHGmOomyyhy05LocCJU+QlfAnpb16K0RWJQm6
	Y=
X-Gm-Gg: AZFdTZcQjo1VI1ug4G8rh1+i1rEn9UUgLXGpJ5dA/6rzbW3Yc2SZ5ts1WbMagcrHgHW
	oMaW5iqx7cPO2tUdsoRRZ19TLnPFnGYdS0J0LOjILwnkttIbeSFViVaZ9h3kqpWlEbCbrGqq/jk
	AhsLQx0MDulStOrIYoO1SLCJR/w/HhuhL+A9n7+jBGAuu381QRvamGRk5r27wfi3jMQWNcSwxNt
	r3ACHMWHvLWwtA0eVOzFas2uevEQwMFtx/YFcmPbURkc8r3SpE+hR0tPB4ljLVq47ccp0wPap5o
	eY+GHFzuiZ/6Bdd5u3XNXMAVFaT6B9WLK3SXbe7fJbLFi4u1raV8l4G+dnzb0t55ZH3SiY9rMAx
	I0DIUqcbyhye2/4vC/GehbxquJHR71Kl6rani11u/oYFWGK0qUwIsTIGNfol4u10gMVVCpdZXYG
	89JhSKZMfsjq1oPRp428oscsMzMmEiON3UbNm5tk8qSfJlSpJDfv94yUDXjf8dQvk3qi3hkogC
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910296d6.1.1798402609554;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910076d6.1.1798402609124;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:34 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: sm8450-hdk: keep the RF front-end
 supply enabled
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
Message-Id: <20261227-sm8450-hdk-l7e-v1-1-1fd1383ecbf8@oss.qualcomm.com>
References: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
In-Reply-To: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3h6Iu5waGTVVAvsWVmYpnbhbk0Y0IwW7b6hsfiFXV/8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIovLfg2klrV9xV/iY9WegrTD/P287lyZ7nk
 dMmSrljTeyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKAAKCRCLPIo+Aiko
 1eXrB/4u6DOR5dx6OtpyX+MaPOqwiQanIc3W2lKNggrm2UxuzP3raXmYsI64LRa7f1IK+uPhFot
 xIV+6tWcPUDNuy/DIuvH0wdMTpuyicoT37B9FvVzxPsojuxO35j8Kek5Nrhb7DuKRzlDvXBH3Fk
 uJHdSdJ4P0CCZV7LPzDVkEYWCywRoujNqLUKXtcsQftHKRMTLcYNeO33uOy7D8Q4Rs+1i2LcdVn
 B4S4cZo3Speqx2FY4gGm17FxlUirCtrwVvVgZMlHnQUXQY2OE0ksKBse3aWfOzxtiOFe/Xnxfmh
 OjWjliLrBAkzeTVpayHVSzwBn7CrEr5Q0kxVEYSL8E/1kpTj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b317232 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=rbhnMeo_GO00hDvckuIA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: MccW5o3-RkKsbpaBwA9YE8p7SKTGB-_J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfXyNJ4j7UdpVk4
 wGJRB+78LtYGT9aS52ga79U0NyJVYW1aGpYmH/RuNtFR5wZk5tqS4vW8FAFhUUMpje+Mr4CEs06
 zndPtVnW0f9VTq2OMBTviFyU6hNsyEQnKVWNEQ741QDqqeW5tCK876CD8QAV4i3rXv/30nDBL4j
 lCFpaq7U1aYFRdXyYyiKIhqnLi50nPJ0GbNvO7rwp/eQkNpnjKW3haTIXaH5WQ3MIXjeAdtL7ON
 OPl8kGbEJYzrOkuSgTZ1YRtu+fzTUWAlxGnhwedRwbiht/D95/GYlgtgBsyrk7+sRUyTcNp+z+q
 njCydFfShy706Gg76x1Dx6Can/rg7+2CMBzsoSL/Nw2MFNGFjvtSrkTyIdE0HST5gPnoPZNGyy3
 eNJXFZpMbu2MysNsYP3sYwi7pbqFNhR39+j2dctjQzG+u05tjw1+bTQcnPYEC7nUqudIdQkrfN+
 61IaiUAXz3UR7S0/2GA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX2r3696X2kUTP
 SSb1oRWHsLos7BFEpWopggQxsYrYmN8n2JYFyo2a5eMxoLeO7QF2UB+mj4fKtoaDTlRaSGqEltX
 r1o3f0eztlTCD82RLXRhodv1w1eRpWs=
X-Proofpoint-GUID: MccW5o3-RkKsbpaBwA9YE8p7SKTGB-_J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

The WiFi RF front-end on the SM8450 HDK (QXM1075) is powered from L7E.
Nothing in the DT uses this regulator, so it is left off, reducing the
received signal in the 2.4 GHz band by about 50 dB.

There is no way to describe the front-end in DT, so keep the regulator
always on.

Fixes: fe79fbce6efd ("arm64: dts: qcom: sm8450-hdk: model the PMU of the on-board wcn6855")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index be0b209ee4f6..16050140a320 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -637,6 +637,13 @@ vreg_l7e_2p8: ldo7 {
 			regulator-name = "vreg_l7e_2p8";
 			regulator-min-microvolt = <2800000>;
 			regulator-max-microvolt = <2800000>;
+
+			/*
+			 * This is used by the RF front-end for which there is
+			 * no way to represent it in DT (yet?).
+			 */
+			regulator-boot-on;
+			regulator-always-on;
 		};
 	};
 };

-- 
2.47.3

