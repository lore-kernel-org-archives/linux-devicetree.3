Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859200;
	b=XPk0wjFPXk73UGDHRPmjWlcDmr0xDWk0soMkVC+StQNPv5cgLah/4DqScG/sJPSECAiD
	 rxnnKLdNN/uQdiHRwN4iRMDiEWhhdAIRpOZpFiBuZoQiUZ2dZ8AkZK31vjfSARF4UG+1v
	 S4daojhaKR1pMwXfqARg0p45CK8QpnEME0GhlrolftgZrqAnPJ/zC7zRwu7v13sZFjSds
	 ajHTs/C3GqsiZ6T6gyDC+zlolXACNWc94+S6pIfhyLedmQbDocXhWyp8LmbEEW52+8mF4
	 dj+sCYaEJyoU5Axyt2tbmJbqCprfp2hr+CpxNOrYYW3CRIOp3uJ53zH8wTajnkORVwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
	b=NSOAxEGQA9wy9GylZyE9TwADEk1qrco/48rgVMWnZW3JH9GeFSF0gfrXg+EhRoFbQfTz
	 VR1Dth52LMyVSPjD5VCyOjv6lf/kCDCycY5AzcbtGr6a7afinMr17qfa10HTgksu4mCzT
	 ZVRwTGvnjMiI/u8gltejIS+kqCDgCUbUF9K4w45uTYQKqih9POyZuzCKT9S0H6afUDxU0
	 TVTFJffP87mZvODTyJBNvv8wAJDYqTSqRVaJ4M5hhZ+sXOuFC+s+W3oX/THZtjm2dpgH5
	 rTisgRAkSBBlyD30mpXCC2PAUaJWvELFnpPQVbj7khTw0Tg67DgTcHrB+i8kw39CdFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB1860A260F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB1860A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUoWq2924186
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=; b=dxPm0adRnpBA0SrU
	mg7EzzDsycwsMExEGzh1XvNGXzuFwMyMpOcbKLbdLkUx0Rz5KPDlxtwHRrLOO6gI
	g6j6a7cz+NMHblN1gvIi/oai/F+P2CLmsF77zFqKuEjWeNIkI4CkZ5CriHfcZeqr
	o70arrUJDRAUtRSrNIuNkutkstEtQVBxBPuueGTy+3KfPDYvOwI10Va6nOkV6K83
	8oZMjtlFrj+yUWtfHnTg3djsxMHF35yUNre9wS/TtCWTJ7+VANe1c6+Trqs2bfVj
	597O1jPUHGKb3oFKTdtchCtEUH+0FCgdCHTk7zmaFHiz9r9zLxtdvL0J2GJpk3OQ
	HFYcqA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsafa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4338549a91.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859198; x=1798463998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=WzTufR0yv686ugaduHGl/R8NQNyUQ4Hlh8iOoWFq7KtZWWJyC6J0t+njOkT3T5kIYD
         NmEoyqSS5UYd4eNh7HaA35dVh3JyyyarYATM4jmRRsrtLfSSHqm1k3P8bHQ8LGg6XbuA
         XK3sT2LQ/dGeszqhtxaU/DcS1evYS1wssmQZljOMnD7zgLBnHAD+5Dqq5VD8jgC03hOL
         FsBedNklRQosXNdczcaagN1AFWaKiSX0SiJp1ur4azF/jJtpj06xu3wyyEDZ6wu/2Ah6
         K18jmUhlnC5251dehP7TUWLNQS/BEL37s9YJxaOQFV4l4jSdGqoxmTrgzso71Xw32qi7
         e7Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859198; x=1798463998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=BFg7NNRsLUM4IjxnLCiDjwCx4Ybz35hjdZPBAwmL/yeEroRTO5CDm8gT75i+1qKQOc
         9Cqu3AyxrMNtkZsn01UcWU25cOf0vD+PXtIRNV19mB8O/1DaAPztIt9fHqNWDjUwTMmc
         W/Df14bBSwW7rrrWFsF4tkf7x7DKKTV70ExUIkDfdGPWIr1Goo3Qnr6Hx2s7vkHW+WuI
         Znys/N01ZysiIXIm/U0CM54xaEyczw9L4/MxarEsvbkWNtmpgRnhearmevnsnfzpLgOk
         ey2hW70VB5VpmQ+GalbvZjePyNMf7ilTLiqat3TvhVu+KXDH2/if79fwumUsse0Bez1Y
         j0yw==
X-Forwarded-Encrypted: i=1; AL+hErHUxaSmI1Juowe69ogFQeK3lIWJk0jk90S1ZA8baO2qY2wugBxPhW7l6gVkn9hsX1wdNov9KSzLV8Qw@vger.kernel.org
X-Gm-Message-State: AB4q+uGBOOqX60WKJP8Rn7J0cIdJWYBY0U9/YwLYbKkdEgOD/3/Q0qBg
	Iiu1NVHRIIaXr4RH/+fl4d10ej+YeKcQPLkGWn+Q3Sdl1dTZRn2t/Rcveqw9UEOTBlEin1oNWYl
	Zxobcms0L8vPTl0O0Ss4WkcNnQ6VYVdlc9BfxaCslq0hKTRf/Gg00AIS27HnMP3mk
X-Gm-Gg: AZFdTZf/hJx1/MUDh56h7NJaaQOGhsrLsATSYBgdn5CjK5f7mCVjnwW5gDz7vgNBqbj
	JSgU6Bec1Vg15Eb6+/NmafzOuuedypMn5gkuJIL472EFokpJ7f/63RtaRPuyqicXHR4Pw7aaho8
	LhljkXnZQ8bnwx8kfZLDFkKlBC9f1LQWBQZnAx8wu8G98Z4pkNT6t5YWEGU1TtEs2DdXjXyRxe5
	tu3U2gAHW1SLndeE0KDbw+IBbez4WEwwJzzSr+TTB3i1LXJN6x7x26fb4WHb9PlVpekmNYh73Zm
	eFs4Qb4jXU+avyvt//0E+u/tdRukIBDzdJuZJG4rb7zAagPuLwwYTiLtqWVFZ4YfAc+a7Za8+g7
	EqDDtYPaVn+LP4pOF26w4xhN7NaS8KCcPhc1GG+swLIvdkvVN7Eaw29f2tevTvfXqfjbA0pSeLV
	O7BmeDOsiMvFGzZIkFu/Eq
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974596a91.13.1797859198455;
        Mon, 21 Dec 2026 05:19:58 -0800 (PST)
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974564a91.13.1797859197963;
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:31 +0530
Subject: [PATCH v8 3/3] MAINTAINERS: Add maintainer for Qualcomm's I3C
 controller driver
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-3-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=1160;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=HI8C5XfkRlKeQAqMnrZVxsKQPmAwF+zm7gTnExYrX64=;
 b=h5+dN30RkFmk1kYycjl8miAy0FZfBPvsJxuAWxbUEGMyx1nkuxcgtp9IIONxSOLP6jU8g6wII
 I0Hd8TaplW6DYvKS+8eMdGQUkp8gGHXh4K0wm3yL91Z/+t5cjEt1Woo
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-GUID: -eh2C4RU0BIdyro66HJdS77tmPVyJYK1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1ta82VW1kIfY
 Mkug7/0+B4zsfQCtL7WNgTkqEMpgDD4qtBZz9aVXwGBuRODLlm1sMEx5n2Ma81xLr7eI4Q9IXzG
 0yFUPM/6MAq980FSXuhidriZp/5DODQ=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29277f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=yC-0_ovQAAAA:8 a=tiOelxa7q5ZmzYUgxBwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=1CNFftbPRP8L7MoqJWF3:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-ORIG-GUID: -eh2C4RU0BIdyro66HJdS77tmPVyJYK1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5gPrLPHn4EE0
 KcswkaTB9vIK0/2kqNs9jUzptRpQWeSMrvDAJcSmtFyiFaUS0JpfbyuWI3vU6TOjvp3Y0eNkUdG
 Q53pQKjJoUrD5NfTNpPsHnI45g5gv7JXc0K9wQenWmQJP/bcfbUougM5SpQHSzY1rKrRXhxuCgN
 8KIVTAs7UJQ9ReaZv8A0P0j7vqAM0spRk1SjqBuO3SSl8VQg65+5iM83pfVsjelIJjKtEIgMbgK
 DxaPvoEVRTrZILjRKEoQ3/6WUSdQ+7u/y9HXioORCtO3R2xT1xprb4R2P6WIZ5vzCkILGZoC5OE
 g5TbizQdZv/vJkmir0SeYAnGfH2MmEzhNWdXC2M6WyHtMOPOnjytIMGMX3PhGmrdo4cthEF2ERJ
 c6oQurUZ9g26Y4E7rKRgTUXsSSRYhezyBkXGepTjeU6gwmvGTxe+tbrnFW1PK9DszuZOFEyETXP
 UljK9DCvRrLMrZkZgXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add a new entry for the I3C QCOM GENI driver to the MAINTAINERS file.
This entry includes the maintainer's name and contact information,
ensuring proper maintainership and communication for the new driver.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..34f072e03182 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12904,6 +12904,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/cdns,i3c-master.yaml
 F:	drivers/i3c/master/i3c-master-cdns.c
 
+I3C DRIVER FOR QUALCOMM GENI CONTROLLER IP
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+L:	linux-i3c@lists.infradead.org (moderated for non-subscribers)
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
+F:	drivers/i3c/master/i3c-qcom-geni.c
+
 I3C DRIVER FOR RENESAS
 M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
 M:	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

-- 
2.34.1

