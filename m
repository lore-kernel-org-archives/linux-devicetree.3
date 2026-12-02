Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214132;
	b=XYdPzKty8DWJekyszslFlQrPLC5kF19QP8vbI5WTXORXDuvwM7Hrpf+ic1gWkVJEKEWp
	 TiFX4MeyJJJv+AVxX3mqdVVszwEiEhRgjNR6nml8bMCCwGNpizYUxwnHta6IIPwh3ofCX
	 8jLDAhO5on7spTHYsZzInykXuMSY1/RjO9EJU1uEpvk+S+8OKngldeDMnlIyTgmgkq+VL
	 h2oKYGpNIWm0CEHDqKJWl5D7OE7ZGuxP1WvHtrVQ0TFuW5VCaP1z4xg/GP7oDRAbWbH91
	 xASVTXnnBztK1yZWGVmpjRatwOUrTCAcWO/Rnt0lVqoCrpvkwav9XpIHgNVFXQXyAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
	b=QN4bVYFcs3jc5CLRV80s6jfvW5dJwpCIeyGkyCmpIz2Z9slWpyOUyqLvAI/jiNvXMin+
	 vBgvhQnJ/4jLc0LInYBf2ATFGExOJwr22Lnt7+o0z+2wFIoGQKWzOESp/T658Q5DDNP9L
	 abYWpWTK3geYdT1v76HCM27vDStveWQDTS3hS0N487PtRFY39yKXQt//SxFbW8RnM2Fsc
	 aQnRUNtk/v1SCwclgj0u5HqIMRELZRXZ2sn4T9mTaIYqvVcahpQgcOXC2Fme3mTmShDML
	 wMBaBuSx8v/zB7yiiYL8hB1RnGXS48L4jYgn9QWc5Y1aVarmuJ5D6joIfcWKWrLjk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gZxKE/VH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD15606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZxKE/VH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5KrI4159978
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH
	/ShZmLZ8=; b=i3JLyCAS18+Pn0s+y0Cf9ZU4kga8E1+64rzPK9T07llKTWzp8Vw
	OiR29lHVo86+jajT9QQSbvyFcb/qjN4wZo5T+aE/hljESIokrBRCKgWp/DlrVAxQ
	clFgd6nKfm5ErR0e0zIPhadwPU7wrVNuINPcZvUlpTg08/U4xiq1tjXtE5WQxh6+
	x9HRg3j+tN8FC8rPX8PQZAa+LqIw1JvbiGevTTvrmtA9BrXr5QMQIDjLt1WOqd1G
	RknoYCeQOzvXuGVlkqRslAukM52fZRcojiet6BEAPwzWNXv6SqGYaLt670MbOKy0
	p6g4cGqiAqjwworsgMxmAczn9b7ZOCIGzdQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a08t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso3413201a91.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214131; x=1796818931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=gZxKE/VHclNpDIobglaD/m5oUpblHeThDWcHWJMdiLaqnL/H/KItzkHxF8TWIMC+vy
         Z9j81Z8TVUy8/MVq2fyG6X1E0/SbDdVgAuZeJy9tSlbZGIse1VR1z7RVtyTJjV2HEO71
         gx02v2CWvT8R5pbINCHEmQyXXVsASyTr3CKb+IkIki/lSiwWGU7FctubFKKgI84A2ZQQ
         sBE059+lx5OPbd8WRYnLI4Pfw1CThpODfHLhYo4KVCtC4YHatVW1XcVLQFx22Xnm9swO
         kx9uZrtw9aa1S5e0W2mQV4UJXmbBn1lj2baC/RT3PwGuSYsAjUCNoI2EwNeZYayhzfKp
         xyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214131; x=1796818931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=2rdY/G5Fd3KGpu4wV54G7MMMD4/IFeUo6G/oZ8F+SDL0+gCzhWkRsNWvpX59VhlVpt
         eu2nBbapNLHp08vj+RoZSl2GeaZxndy8S/lG6+cnq4931caBMNBPE0BzG7v4q5aeLE/F
         P4Ga+vDIlIDYGsZhZAFzEBwietGXNDvWVb8h8FtVN1zNqTXE60EqpVUZVYkrMkhzgSML
         Rv9bTnsRwtQWKjRf4BaXsE1a0Bf7z/P1OOOGSUFCuaeEdOBka9BLF5zekCYKaa4QLn+L
         smI5dUMbbJd9R/pJvcYv1k/Ta0sJu8h0l45NZPBC5p3YMwB/YcClBUR4lGHh5Ay+1CB7
         F23A==
X-Forwarded-Encrypted: i=1; AL+hErFZBnvajqPJ1XTWLhNfsS+FIzy3LdhCizIsi8g8HeLnrjNpMipFg8yZ/QDadUgXOP+Esuhij0RgXppI@vger.kernel.org
X-Gm-Message-State: APuU4Z93x9iT3MYR8cyQWlFumEMtyLC/r3m1QwPs2e9UrZioVSPXfL9J
	3n3uX48mXYK6g3+5QXIEmRAmZUn3ECeFeR9LS/H/WVSk9C7OkxzQUahIjDshDEzAuT+UBGgseCv
	UxOvW5kSwQ7Jmi1jZg6cBq2gU9jv4U9MgHtPopCl397sD9DmG3jpNCp+ckO1TToWw
X-Gm-Gg: AZFdTZcIFFrAf1l/JJp5wUj5jXQQiYkl+BWVlmmCeR1PpA8IiNbFruYvGhmfSOq08CT
	QfDnl/PaufvSq7N2AWyIa1liUu7bU3aveGYk2EpPmauxNAB89VJftOxUtrBkALFUgB0u6DOpPzC
	aQdImgJnKqwf788Wm1mbCK6d4piXVoMCaDI1Wohn2WbVOac5ZHYxdSx939yusqPB3oaPCzYIuHi
	UDG/sCRx79URPQu/MmHbebh/xDwjaDFS2XRBPA3drqPAg/bEdqG+6T5wSRXpbGbo0Xec1n4GSbn
	j6dv003KpGJnRcAPJPV6gNsmUj8nVqakUjzpKoftulOtl8gE7vet1C6pVQoqIsFpmC5PYtLUG0I
	f2F/TDlTYc1bHO/sStMPJL7fcSyZv7EzkxTyFGgCCbflHZ23aOK5fWHaDmSAUPh7PKKjwWGBb0S
	tFaPgQ/o/Bp3bRHeapS7FcsHljk/hcSHT0oofA+ZqMlxicJRDHoRShJk5J
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725936a91.25.1796214130523;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725918a91.25.1796214130045;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm67248260a91.5.2026.12.02.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:22:09 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  2 Dec 2026 17:52:04 +0530
Message-ID: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 3gNu1anQZ-WALFbFj0_mHlAZNb6EXRkJ
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b100d73 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX0DEm34EblT8S
 ks1f1j1v2fvzAllLu3XhniNdQew5b0Ep9cUQ559w7A+CRzJE+LIM+ayJnWXhl6C2LyZBulyYoGF
 D7ZB59+YAdJ2Zm4iadBrklpaN0+qIsJo5WxP7/OVwDt0XPxefYGi+8LML2TO2hQMCRoz5n46BNF
 Jh9oiVsNFA751ICBXRJ2bhiWJzHGHS7XFnVeFyhpiRD95pmEPs68jEqNNLOuv/pO5rBtUPmFzdr
 MCvBtJP1GYEdsRkO4VrqhNzc+MvPFxIHHAuapZaaZSkCbK3gsLfigA621iWvqFhBcu+lqvBcMNc
 ERk/zoQyWOki0KhrrI3xEDts+jHbs3ZSgW0jFkeoks4XCpqI8O2QrXSO4csz8Sa1XN7pnNw20re
 BSFdHey+jGL/hPIz0OKYN5paBgkH5c9mgTpiuRYbGx/rSwmtkhvmFueS5ofTNmlqow57Q2HQolK
 WQc8VXrZn8T0B3TcQ3A==
X-Proofpoint-GUID: 3gNu1anQZ-WALFbFj0_mHlAZNb6EXRkJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX7eqLJrECgpYr
 yczQbdfl4/mD3lvgumt8yxeT/gIKAbXSlnuXx51ctDzjoUUau+s37R8C7PkdOPHmXsEef09QoL/
 2QcJxNbqku0bV0Drgb+ENEfEtQhUSpY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

Add qcom,seca-pdc compatible string for the Power Domain Controller
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom,pdc subject prefix

v1: https://lore.kernel.org/r/69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/interrupt-controller/qcom,pdc.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..e6ff08a4e979 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -49,6 +49,7 @@ properties:
           - qcom,sdx55-pdc
           - qcom,sdx65-pdc
           - qcom,sdx75-pdc
+          - qcom,seca-pdc
           - qcom,sm4450-pdc
           - qcom,sm6350-pdc
           - qcom,sm7250-pdc

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

