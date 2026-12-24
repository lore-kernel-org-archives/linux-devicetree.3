Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083149;
	b=3R/9BhduUGvJax1mSeJb20IQPM++IK3T/xkC9jaB62hY0RXsN1Ma6YhNkdGmWBFGZz85
	 V/rhB1kS99Yz9551G2ye+1gktID9EWv0y+QMkNgG1A+SQYy8vIBQcdrsS7WbUwwrwvvo5
	 /oRsIKPq3KaM+53mgPNyWQWYiCHplmvs4E4XKn0iF4tKdl2V4EHIIVMUKgXRSTpocF6Nx
	 FdM5kgHcC5CtWrjdYJNa6RsqA+YWrybJJyVK+HaKmlBPE2Faec6QQnbQfVxFxeHqNQKgv
	 MuPyAbVkzrU19qLXLEmo8lUaJMHKUQJmrOzYirOy+THWh1AIz0/5QmkhIjd+acbOs3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
	b=WkNQ1dDSvGjP2gub8HHpUCFlslHJ+QhDOLNG5Xxwnk2IEr9pP73d7UQWddfaJfNGPHEI
	 lmORYTsbGPOyH5/1lWlvcL9lnqlrv7S98GxjlM7Uk6W52qA9Mno0VMQJudGuUtkHAgR2g
	 VbWsoPFyKwEs+08SWETNbBhPsYDR3Kfiutxoj4ahoZgJn1dg+GIIGNhyY3NCteiyzFhtJ
	 HoxhT5gLYia8/bJW2aD7CPhlRiZIXiDvBDLyh0uMWOw664onMWk2W7xRCe5eRZU/hkroS
	 zxGwSBaDQ5zGPkQzFTqD+ZHx5YCiiwjpVizEwYTl/OklsMmwwCBLWmY8zz+8eQee04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7E1606A683
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aCU0236822
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=; b=edM0prFpb7mzRKm0
	0Vd/7wlSmCJgY5P2svdijil7OsFLsmd3R1KP2rFvjjy+OR867aeemUFamRVX8kMk
	8RszrJ2MCVpG8kxuDlQHGCA4DOIFKEYqL4u7LD7sSpPDcI5j/1G6zyBA1bHJF61n
	SUIp+o1fZzSDBZDkGm95c5dxlSZJk4ujb7elcfKlO0FR8Ms2SkW11u4N7lqOVTcY
	Oguhu5LhRh/JlAFNvGtK/Y/UtkVnBXjoSXqfLjmFl8TTLu6pmE9Ln/djRz+AjlvT
	glHxauoxnK4pi+6mxLX41NJ2Ic88G1D6W7CLjY63yOx2H5B9wvIZZuZBS9+tnwlO
	bpMLPQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnj0ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso565932785a.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083147; x=1798687947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=LecyRCZqV0qPPfg2q3G7uRZP+cVvUN4uPX7426Or0Khz1eYq2KfAHbwBn8HcN3b88R
         rLdpmdTqng/dZdhabDKdVuZw+lHfg8Ca4w8rcarLaBXWtIwnS4d/p2cv5L8n7n/WiUrS
         5kDP8O1MPeczFV2rS5cHb5tm3sfgNXfUZIBJuKZnlG6G7eVMX3WPGBBo8arp3XPjhncb
         o/+Udxt/fITAM37vROEa9QDj9pf1gABhACTcHP6+Zh6IpyPNcIhFebuZ4ZD25i15/+ew
         /kSUOV1b6NKz2eRejwn4hTAku080XXve23FlMRkgA+nY9vyo1QkrM6FWixwjyxtyn8sN
         4jGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083147; x=1798687947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=oFS2ImnZ9zBTxiC5FGSoF8zIKBL8G5bTCNXJZHXm7SmHfZCk/6Sjy7l5S+CKyIUiyA
         WLFeAIAgzjSeSz1qRbgNbXmFbTmvJWgZboSYbSa+JSbyW3g5SS4levJJgKtFSTro5ycJ
         floqmHRGg3HX/qPktjeho88wlKWuCoJ6WPNBMkdhbI9Vr0pjl64fUtRWcCzfdgga2IuE
         hIIMQopTSPV6YKGsgp18Ee7kADDVq5KrsReWHRmrpVvVOwoZkLjjBbDeV0NxvrgfuHjU
         taQ1ewvo+CyCm1/R9yyoROQnEqMzOm5DhI27aV5y7tDZo/+14QE0QeaZ2shtbz7PY0S9
         vB1g==
X-Forwarded-Encrypted: i=1; AL+hErHzbiHfLjNJpI/fLklRtPlgMn1hTeSV3vxhKrnaf6ui2oEFBdCE8EGf3dz3zHG5hJVAUC8xGG4lp3hk@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ4MHDL7cDp9cCSX5RJ7uvkzJ8j6xDeebVf0SMGiqBWNW+1YuG
	85jqhvuY3COKjOun5xaOkWq20e4YoOehiN12iEGkKk4SuI79viZZ4KFdUdUkO/wIJ6RHmJ8Rqc9
	DBd819zAj3QN9SuOYmY/wrKIClNeP3RK7Wma3zAQgTkWG1NINwbMsvLC9W7zd4gFu
X-Gm-Gg: AZFdTZeMtH8y3eY275CRTfcN68aiIVxW2DT2xFbtg7k0Ug9te/uMp6Qa72IADNa9Mp5
	fKJiN06Dl5PFV6k+eigfX3rwOrIUQh9W8/H+ZmsD2Keddn2k2BGxY2M+q2MGhAmaIKjNmRjdxvw
	GsnCemCIyYZV/ApPMxkBa9S70xeCIXrf55EqGiXOZlM0+z8uQoVsSirEqnVQf+T72mNWYIzroKe
	OdaNFU6BhH81x2/Q/ZFoQ5Q8OQH4bpeTfdn674TuhOdlyLRlcvxkoKrIU9hy7nHza06qNG0/j2A
	Ebu7NXObJMH2nePX6ogO9QtyVxtzRUrE5p40RnVRFHDbmjlq/uvdTHM8IWR69RzgDRENUkwC+xt
	JqnGP3grY4L9N9WlCtNRlg6C5+w9XAKB9pQ1dZPPYoANV9GXDMc2lNcXhKNDGnEW/prENHrRT8d
	sTz5dw3+6A4oMTCdFVsRikREFwXQ/cLGOMylzRQAl5Krgvsv4ExT2u2D5P4ICyExEmqUW3cfRQ
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443644785a.63.1798083147089;
        Wed, 23 Dec 2026 19:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443642385a.63.1798083146633;
        Wed, 23 Dec 2026 19:32:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 05:32:19 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: qcs8550-rb5gen2: drop the second
 PMR735D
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
Message-Id: <20261224-rb5gen2-absent-pmics-v1-1-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=952;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tIvKwma+wRsJh6Y3PgfEizefjASb8jNzgHAavpx+/qQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLJJGTd/ihMoPjHEOMAiU6imOk5PHtHZ0eCNSX
 bgoXMuIg/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayySRgAKCRCLPIo+Aiko
 1cstB/9T90DIn79stsJb/Z8z2C9vu92iyIrjkkdLZ2ISdI3088Y4hXM/v0iJeezmDPhILgg9RaY
 HlEfwmrVr2KiTEH+6laONoNMzTOz+DvpEO8lEhWQnjuUC7MWeQKriiwzuYfbn9bgzQu5MEZZSO8
 3cjyE7MRiSWvupzwgn533LyCokhUyyLAKoRrreeTz7V0Szqesp935b25WKLBGxClGubw3j9bbdV
 7YBQDC5j56hmTZ0gVbv+TZxnYoFUD6k0U50op2IyWeKfM2hz83eOMWowNvNr9VTuhFgV/0v2AiA
 L3qVJFBfudrDZ3lHiBGyxgDx1Vj/3elRA2D67ifvYr0BM1Ow
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EbjaWvvV6_RSx8t3_2eK9XxN2hqvqZh1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX8f1Ei/5lmKa9
 DWhCbf3Xup0olZCUalA4yitgJ5skeQkGn9RDfQuK53r4McKRS4eySjLORbjiKY/NRNvUi+xIzv9
 PxPKq92IFop20KTQKWSmCngSVdc4NpFx1jMvSdST28kZjqiqsMfFhYK+28i8k+0f8emydwzpZpH
 LjPck5ZUXKog0TUnRPQB4ZfD/vF5dOlhBdmwqvFjTIzMkWVuM1xAeomqkPC0kpFDBYzJVO3yllh
 qceSaHVRfta8DC2FulUb04HPE+c2nUPswLXkCJkQyvyDmxoEIVFyvjKwHwZ7fCa0hpBbTRJBfXW
 Mi3LdUFirjRXYMh1SuxfZjOCgU52xUR+AbvtfboG9QT35wxyO/5GQoX4/L3Kg9M/hVDeiyxDvY0
 ok3VTgZMKYRvFyxC64J0o2lyxWg7F3ynOSPjFatm3mXnIpV2bV+O4PHX8O809GWUewT1ImCvYWS
 mBXi/i1ZA1IBNDhIJug==
X-Proofpoint-ORIG-GUID: EbjaWvvV6_RSx8t3_2eK9XxN2hqvqZh1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfXxEr9zTdhXdor
 X99cq2aXM9MiKZEt6NoAbPUUALW6TxVK7DagM7dXWHs6jIWz+cPHObDYkMFPQIejUdlKfkmZwHr
 CKehw1cEmfTTgGLNMYEG29ESfznWUJw=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2c924c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZSQtjwXpMXXlUVmjzNQA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240013

The RB5 Gen 2 has no PMR735D at SPMI SID 0xb: every SPMI transaction to
it fails, the arbiter warns at boot, and pmic@b and its GPIO and
temperature alarm don't probe.

Drop the include of the second PMR735D.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..336ec6eaf97d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -17,7 +17,6 @@
 #include "pm8550vs.dtsi"
 #include "pmk8550.dtsi"
 #include "pmr735d_a.dtsi"
-#include "pmr735d_b.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. QCS8550 RB5Gen2";

-- 
2.47.3

