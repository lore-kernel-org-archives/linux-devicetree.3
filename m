Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402608;
	b=BFZiX/lodKUIBLntBk6/aRiuyjaAu/ZRhQ99piKVAXyNgSicMpWalUIgsFkO8FeyA19k
	 HDwYIbBaL6BAXojp17KaO/nactK5XBwgUmvGtyiSPRRVu9bNvoTDxKKJk2kNTmxuU7W70
	 zyUEbXVuJiQ84AOJEuIa7S6mG9PKn6I3SK1NA26n27BIM8DcL1+lmfdliVSQaoQE3Vyrp
	 stnYnS4rwLsStdBHxQ51Tdg0eCBxypG4cPsdUMpM21EV3RAIUEIOe54CddRbKY8yvr/Ro
	 so7/M+chhIAiZuo1nRjc6vkioYe1kiNH7ycoceJnF5TSdZ3lGUtUcSt0xh5UN4KDAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
	b=hRHPx1Hy9j+hIzu9f/qTSn3onShfthsGyZ9W8VdYOiv1V1rp+m8S6U4ZjCQ3bLHhmgMr
	 6zsttHZ21Yv5IMWj7LGYPSqK9VtbWgTgkXs5t+EyfvfG4QyH1YGcP1330C6zYlg/90uTT
	 WV9MwHJ1ZlZtx0vpnfB2pNDCNxu6Z8DMApFQwyxzDJHl8D+z+nxOokKHkaKTuYM8A08yE
	 M4t98eMrta49FmXm0j3ihANqIngR3UUvZA5i+uCX2B0qmwEa3S/jqOHadg/W/NwU6yfAa
	 LOdCVfR3j5sQeyxIZKP80dYfAZ3nQZJXZqvJN5KLH3Zn/ZQ28YUDXnwsydaD6UTWi5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOXbxEvZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpisyQYa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F8606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOXbxEvZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpisyQYa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1Hhh1102405
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=99R8js0SKUybkhepSFQ2cr
	iN8SHQ4vMo+Gt5EP3JBXA=; b=VOXbxEvZPKya9ULWZeyK4zvk9A3nim2ruFBhhK
	8AIy7ey/r7wfofmMtcw+XqeyIRzy9Jwx24Cwd64RdsHCY3vL+GXbKqxdW0e34oLh
	1rf/DV7L3cYSgLWMHket4FA6mse8JL5fQLAbRFZXvNLudafsvFv5GNek8eSbCYub
	s7wgRkv3tKqDnbL8+y5Kg3HsNc21aCedLX84XrpB1KRUHkGF/boZzjvxGAhIQiK6
	XEa3XfwwGxgI1gao2lW83bFcXlMwL5Xo6PsNQ+1d7W8VLHrAjPG1i9wXX047QQsf
	WJSa93+6siZZ+1yfCiAbMjh8V7hnp99JvOu1xw4vUiryP2SQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0u1t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso1123526585a.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402605; x=1799007405; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=gpisyQYaKeMSgR0MRD5+5a9aLv0KVGG63bmxrF38JW2AJBOHrGPK8NGj1jXQFDBuW8
         n/g0eY1m5VRpd5Dvl+3rYWUuIB7HH9b10Vk+eWJOgLxajR9YoZqgiqa/1cJPj6KuSeHK
         l9C+uzCYCc7TDWBc/28eC/t4mamXlsx0TX7p+k6u0CyODdTSG/FekAIm3J9Xeq5G2nwW
         +/c3n1HJ+sB9jm3rixnymkvlbL1zlv9ZhPel786IePdJEHPlCxd3C/3EjjEU9jJlcxrj
         Wx24qNkWOYWMHTOHtwm40mmxNNAIIpc/2y96sanvvzbCYpe1QevTQw1bAb8wllO1FA16
         Zhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402605; x=1799007405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=AkC/ltGJB/yBtitViEVqXvGaIwfeL/2UtLmqwYehcV2iMhYw222FTxLBnPiKAq3oWN
         T4/yVc+88EpI0dFSYeW98Yahdsn/qfqW4oZeZs9CGabcGrVzqNdRdQ/Gcw4wNqMQ7TjP
         TiD+GvsNQEY5NaqFRlxMFiF7KXoZ4cIj4zVOTH1YLZot3gzOc9igsMcanhC2eOTaWwcl
         MMvHte5siU8wgRnPcH7bndl9PmIjftPJGevOgsAEWHiLxwzHLm8LMAk6COGnL15ivfB+
         XuWWSjSWGjXbobXQPjOUmqTvHsHgMjrJCsJTkMycFe8T9bffonR1sXRhl5ZxwqEapmhX
         H09A==
X-Forwarded-Encrypted: i=1; AL+hErFJ6y9cnd4PaWrtHcKFb7HtOD8oMXytDAUPseqr9nUO4pr+PqDHQn88X1pgW4pmRwDFS5MuqeYRa1ZV@vger.kernel.org
X-Gm-Message-State: AB4q+uET4vbqWFFqiRvzojKWw7YM7kHkiNqWuZrahYYYeMAYmghG2ZG2
	HtJXRrbowUqxlyjj/x7FxmZLdaKz3mqZlae4wRa8QffYOz2axAvU232k2mkOM8qovFhkMMPKrhB
	eLJ/wHw1CHqeDziSW+0BWfpUcGKU8e6Gsp/liRCTXDg1iQmdzQNd/qJi6hurNvIOjbHAk2DX3pP
	k=
X-Gm-Gg: AZFdTZd/8lrjXVRI0A1xLdYiVYOQiWQru5BTfPzXQy8wadLjbWDizXOyDLU+L77Fh8W
	uXNzkNK8mAe0c7KCUcu60lFuKuKWspggNjicTwXzik6hZe8nY1hd4U7OMQ5g+o7QPhlPCQNd5JX
	V9SfD5KK4hEMDQ17wWIEJEND1jtBngDmwUpnoyrWzJIpP2KoGIIau73zpJNjIBa2SZUYF5AxKlg
	nQDxvufcrl/RMnHnfjM5dApOFDuNq2tJ9FV+s9pC0xqcwZnSGUQtqk4EazXAAHt/qohidQXQvUB
	m0iX/v8h+xyhvWU1rEScbNvhRSVOoeoRllloPBkssCE41y7dA1dFjK9TsdzinxkeQRUydH8WibT
	EHEpFelViE2jFHirzgN94JkIn3EPg5ORlLJFodBaJlF6LFsSRsMtIIfousWZ3dURAiyQFUgElIF
	eQRaLjQwClpfgatqZjyMPKfqjK7G9wz/yPXG9i1K9YIVwgbLA8MIwFAqNjMc4cPHu12psR/y9g
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269892285a.45.1798402605283;
        Sun, 27 Dec 2026 12:16:45 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269887985a.45.1798402604850;
        Sun, 27 Dec 2026 12:16:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8450-hdk: fix WiFi reception and
 board data
Date: Sun, 27 Dec 2026 22:16:33 +0200
Message-Id: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACJyMWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3eJcCxNTA92MlGzdHPNU3SQL41RT49Q0Q8vUFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDdirvlcgAAAA==
X-Change-ID: 20261227-sm8450-hdk-l7e-b83e53ef19ed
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AKMMf1gB7q+vfO+pi2wNQZrU1Bmuv1E+KMlVgb15v5A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIkPl97GhDWol2GAXDNPniWo/qR6h0y89ZXq
 ijcbtQYSTaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyJAAKCRCLPIo+Aiko
 1eRdB/4s9KXpJ9QxJ/rB+wdsU5j4GUAgGZZmYLGy1rBIrDJJRf93hFJ7h2Cgmz1OzjKef/25AnZ
 Nz3T5GpGIJRnb67rqOQPVrMNMF7qw/5b1VJc8j6wklrUa+vhX/vrr13gYnysqgDGEnL3pd86JoB
 wIAbqDaAkcLbd6OQH9qNx4PRnjJYy6RmbAvLLPEIzkNsv1AlvAxrzaTKu0c4y4bVPXjXmqSF05p
 hveIw4jT2BW0GjsABvoygsMK26C3lLekle+PB5x+r26pkxI88mvdFolyTSNXRMAtzUZMj7RR0DF
 02VlgQ5M/FIZFtgEWls42XtkjOFKmNo/zE+Bd9eH+LxSDiab
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b31722e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=fAlN0B0Yb_kh15LOX2kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX76O+1J2MZ50M
 MZyZxpG2GoIOL7EI39TMW0MugmF/LEOAT8OfGKPAPYb3l9CeXem769M298lymGgjsOU0dZUAOMl
 ThAY1flPrFj7IW0Is0MnHMc0ge88Assx4zSFc31lK2qvfKjCnlePsbCUR9ne9c97jSCjcOCzyMD
 CZYAo6Nnw93CctfTHILWY/cMa68lwwg/N20TCty213NVqROtzoqz7QYQ05iCihOfvKqN1il/1gh
 fE1s6qS/hViH+pENYJ1PoTRWiSfrW9XGppZqTNYpU+uCGeHisce3OkbAB0q5Xu8HCM2/WPcv8aj
 sK3gdN0t3/jNqtDyf5T/BoYGWTzIeTmLpYPDJ1Wn/nRukzbpQzdI5x8bAqO3qZ51rfDON3d7OdR
 l5+iKl5dnJ+hpzA9rx1EieaFfTIonMv66cZRLtyoJ2Hipom9SJcX06KffXEjT2bqNHyZgWDdv2t
 AMQn8AXmeLJM+LpPR3g==
X-Proofpoint-GUID: T4O9_sMPWTGJchaqvD_vIK--p_xJxcPT
X-Proofpoint-ORIG-GUID: T4O9_sMPWTGJchaqvD_vIK--p_xJxcPT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX2GuYtWI6i4O1
 xuOkMNOK+gGJIicufQFsufL5Zrxqydvd6G19tOP+n0fiyN8ylxd0STFr0DquzUt3PSMFzciTcNd
 db+2cGErT2JlPUnkbhuasVUZIq/X6bM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

WiFi on the SM8450 HDK has very poor reception in the 2.4 GHz band, as
the supply of the RF front-end is not enabled. Fix that and specify the
calibration variant, so that the driver can select the board data for this
board.

The board file will be submitted to linux-firmware separately.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      arm64: dts: qcom: sm8450-hdk: keep the RF front-end supply enabled
      arm64: dts: qcom: sm8450-hdk: specify WiFi calibration variant

 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 9 +++++++++
 1 file changed, 9 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-sm8450-hdk-l7e-b83e53ef19ed

Best regards,
--  
With best wishes
Dmitry

