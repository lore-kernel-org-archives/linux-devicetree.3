Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219205;
	b=4vVYMp+fx1u76rn84RiyDenER8VPh7W/zYqQTsVfO65k/kPNJuWLy/MmLM55XhsSKxUS
	 PUqqh4A9V/ecQezz4EqSz4YOT3QW0RUQAmyhJ33jTs8UgGZjKFYzmqsTTpXGD3H4r+8+K
	 bQcgKcXub9be9iXmSgChI4y+iU5Md0zcygpgJZXhKdWgt4L8b2dr+D+PXl8wtBXxEZYbv
	 Hce+E96XOK0xrJh9u7N1+A1ewfCNYwb3QhFRDsfifNwRU4O6fiN5RpDbL6VSRuZnsk2gQ
	 aZC7jDOuIENm8l4k1Ceby9CIC3iX2zoOQ6hjTAf2ScRPnY2bMIC06NM4L0/vHrPLzjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
	b=G/mpEhrXKorHKUjgt3CS2/cqmRGspH9O9bP0oLSSZ/AzbWundNlE6kvNlx6iYM7oxI3+
	 8o1cBbfwNGIhd7ziX/TkB/B3kIH4j5uN6fVYJ2niXcbXPdKNYiCpmu5B1A3CjJQ1m6RYy
	 /aEGEEWa48ZSEtG5RvOpktVPuZ15ZyD4yvk3tyVgqDKgfWCLjrssNa32S44sRGOPvKyVu
	 HypCjg82lrImwiCI+tUXLCTLAMiYLTM0LYP9ds7aIfL9fs/EAm3zg+V544dEDgbJZlvNs
	 PNuda2dj1ba5psBRmWnEUqx0YFB7T40JTG5MF08uHH3+/L3r0cFC0LauHjfz5A5oV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnwS3Vc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWhQHBic;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB5A606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnwS3Vc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWhQHBic
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BPGo8018889
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:46:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY9
	0ZFrVuBM=; b=RmnwS3Vcyr2TXLn8WCzUf9AiAod6Hd4aSF0XIQf3SPSIBRe0yvH
	8wDKsS4mMw0j2BZI85K8WdpzMH9PQGERRV+NEuPasXLjS47l9WtuheYojXGMCWbm
	55hoK5u3T+jEu+bzhJQeebJkPOvvK01NeNPj9vzw+w/t6gmnurwaNl7+7vYLQgTn
	RU8Y9d5wlzxDJNfl42kbf7ToIORETzaB2vvcw+/400A5sBZcptWGlvuKOzKzisss
	u3s7O0r0cliszdZNx9WKTkTglOFZgoatjtyh0oywS1f7OEx6oM0FbrDxa4NRD9bZ
	NmES+by11nBUEFlrJHxfrkUZBWmCtM+3e1g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bs7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:46:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92125693bc6so257857596d6.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219203; x=1796824003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
        b=PWhQHBicqDzQd8HspcuNmIQTuUizWo0qEDhdDn2IBAk0Tz/dZ6v5a9hZshUGKhE3Gs
         MGT9YVPYHdjTz8V8WoVQL6B1syWmholKKA1R8VXFVDBu62HspSH1ZGvRRvWoUBjEv9po
         fgZuqniNQnyGVQ30IO7sOfVMWls+JKTeQ2URo7i3iqZeXoP/s3byXmv3ZLi8gy4OqCAn
         1b24z8KQYQUs/4ShmVCzHELnCz1ySU5dGbyOapVCv6SAQBfcetnHW7SUGQ8CAo+ol3Bx
         vWxiw8ciJOm6TBHPyPgC9P+UWr5MnYyXXPr/BNjgi7bzE4IBkd6MheMOmdW/PXRqx1I/
         LwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219203; x=1796824003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
        b=WCORShsYYfdaotbA/I+cCq+8yaJUavVWEv7yOgO8Ux96KASXi4pfcKBJToO4eQ25Qs
         eBJZfauNJ75Vbf5LSMiAATJGfV6gkP0/p2Y8dstY/JOYVMe7rWc+yzP1Oli7uPDHnKXm
         D2nsdy+5MaQsP2rSqgHjDYMyis91MTUF8/bpfN7lrVxPjW8x89MEyafFqxiYhzw+Cnn9
         4l/4xYRbVrpgAd205N70lX5CF+EZeOxOtoc36Zu32Ch1w1vVjymIxAqfPyBF2SHQpnGL
         F718G6Y/lUyhH1AshqDihZGbuIeT+1IVzwdkjC8vIt1qA+LPOmITPAYXAIbzMtERMwOq
         o9HQ==
X-Forwarded-Encrypted: i=1; AL+hErFYhZgzWKR97v8zhjE+buQFiXsW5GliqK7Fj+VHA98amHdp4uwnlMbT+cR42XMixghQbgtIuOOxdQS4@vger.kernel.org
X-Gm-Message-State: APuU4Z/hwBElm63shply/lj6Cxkwwh8aPKWl2gpEHtdB3IA69cgY+wL+
	PrIhVOottmkT30GV2pJzS8sA1lpSYZoBxVCDro5ISzrMBo0BcqIir//Y9Cuca9Mn3puYzsa+MYi
	YJHyh20Rbey7LU/Tn7x3LiKEqKTePWw83o3aVX+zyqNGd3w4SSwSJNJU4V9a2FDeg
X-Gm-Gg: AZFdTZe3OZHb61avYliMXbsOjeeQotNrH7oK2nWvZcdefd8FyRsI7UY3bo6g5lJHDMu
	WzFfanPGORXec49dyKgvNqzuL2n4+HbXGI8ZJxaYGR0R3Md7paEwVHsMkRo+LhkzC9N45f1WfZV
	WkdISQj2/67+dMjNnjEg5QrjIscTdBsOBcRYcD8vAIfyhAN+EgIxOBXB87agIFXRde0XSo3JN9r
	rn9a0Ap730YZOifp3wVZKMuwVWDgLXk9cWS5drHh8LEbC8Nuj+8MyjBFR+rfw81Kx4H0tnw0E1k
	r1dXRC4FcdHcmeoqUDIKxvbFGgkpfbmaLLvwLRI5nyLR/zUOGSLCMUe7vFiMfSdPGTY8OhnUY/i
	RhVXnQS8k4LjlV3n/urfwuxbQuNQF2QTXY72UUtjN+BCCMZPC2c9z6QoLajKcItXLTt+f2zHD6d
	oM2hkkjoYZwaB2YD85gZD6IpP74NFQ8TSCtrrIKP13xEKzoJT4hVaOOsU=
X-Received: by 2002:a05:6214:2dc4:b0:921:3475:4bf2 with SMTP id 6a1803df08f44-92134b9d275mr732188116d6.25.1796219202482;
        Wed, 02 Dec 2026 05:46:42 -0800 (PST)
X-Received: by 2002:a05:6214:2dc4:b0:921:3475:4bf2 with SMTP id 6a1803df08f44-92134b9d275mr732187676d6.25.1796219201838;
        Wed, 02 Dec 2026 05:46:41 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:41 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] dt-bindings: qcom: Add Seca SCM and QUP wrapper compatibles
Date: Wed,  2 Dec 2026 19:16:32 +0530
Message-ID: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfXzGHB4/U4G4P9
 srsRFNYxD3ofhfArcU8xiLe5pK3MxVO5jROeUaIod/G1WvsjF4D/gIFAi1aLcsnWRA+ijdsUyy7
 /XLAZrPxvDoWupE6AaNRLDYiYbgTpcQzRRvfcqLiadaPEnYvWB8/VQrTDjY18sQgnHr1iOYdE6l
 Xe7VOANZ6qrrGMiXYdkv5JtdKszoY/MBye68puglx2uDQko5MC8pFnzrcI3HZ33rN4dRgB4O7hq
 YUSdScf0bGv30QeruBqMTwbIaYFRWmPlqENEH2p/wDRFPjK7bYpwh69HeomOpG209oauvpG+yyE
 Cq08fzHQX8t8EGGnbkqxG9sX4go1nMXdNt3FzV6Od55GVI3uVkuLlO/cLojSVplfx0LAM2FKDwP
 qj8JUWlsS1qtWq2dpJUbWt/J28YOk1nRkMFzUMsCxKWxPEvtk1Kw4hXHp7I13MAA3u+MUpBPuV7
 ZFUPsUiwgzXxPiWi2kg==
X-Proofpoint-GUID: odYqyn2lprYjXXYDXFxp0knmdrQV9mbg
X-Proofpoint-ORIG-GUID: odYqyn2lprYjXXYDXFxp0knmdrQV9mbg
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b102143 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX9NVSFMD4h+8m
 Rz/wF3MWSEpwD3QUH/2wWKo3ZUrDRkuy92qUg2AqGRNJkxLU1DeHwkyHw67e/z6WxmOBJdBX6ps
 TnSLDmSHQSCr3nBc6tQ+oxut6TpXrKM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Document the SCM and the firmware-managed GENI QUP wrapper on Seca.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Send the SCM and QUP wrapper patches together (Krzysztof)
- qup: fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko), and explain the qcom,secaau- prefix
- scm: use the qcom,scm subject prefix

v1: https://lore.kernel.org/r/80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
  dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

