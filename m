Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139173;
	b=2zheURewdCP5L/GcOvQpQGl0JPhiLwNQpLWVvtqlVijvHVrQFd3RDEtVQtiynWlz9f6S
	 lVx7sh4sghsrCGJ9mV0qMWcYgqT8e69aoSSo7zVm1schhprzJYwdoOqReL6VcEFhgRgkc
	 GqLCJX4XEjkofwCt1wbm4bttGLWSyVQ8r661N5YCXK9BHGm696S4frEQhlADzVHjNO5jA
	 nyL16zcgi9JJITMvRJRp9qIEwBG/WTS+lyv212fZreTPjvBx/iy/ZXBoQwnKuvKAoNWxr
	 1VPdlXRlYJDL6wg635I/r7RhSwWBAjyJcOsDCo8tnNcSKHkRZ0IAIwAhIUTON4y2lQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
	b=V0G4lleJuswfaXSMPRzLaHPLv1xeEWvqtMZ8oFyYdzwUEKzaURZZtOO9U0n3TEJlYWEw
	 wjXn3qOn2wpWt/TTYdRjhObPi72iIMQFPcuZ1wt5LvOKMF2ErquDsrReedplDi3+QsT4L
	 /DsnXA/mD2ZdbswRQsa6M9CFuLGw38g+hN6F7iASaufJQgSN4DbZBTZeUj/1cWGxF5wa+
	 50C5O750VgXbPXUuty/12dbuU0hoYKNsvxC/gsScEaTXPCZZpjn0CwSgdBMwPgorhPBEi
	 hfOTUGHbLLyaqDqxqEr41kkHaFIttw+5ywOoM5KDz9uhHqyP8kI382VJne7zWogH+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L/2/X+YP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3QdHFvq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7BF606A322
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L/2/X+YP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3QdHFvq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ZBP283951
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=; b=L/2/X+YPD8JJ+o7H
	ueh+KpguQUWn6pykUvkh2bJPC+S3GCaueXsBbiMFnFY3xcMe1+nTRxFj6taRHlyJ
	O9zJMBKHxIeOI1KLrwyK6bgZUpCqh9VSijPhs2gxHaxDtlnwAjwgQ4ctFkTh/NN4
	0x2oAdE9aGF6oTAFZHieVAobm57tItfQN4leOgDmNUK5iChVygOJ3whDDSxMJzZe
	Vt6z1Rw5dca4icmshLAFE/zLYt0bMCCjLW/UMUCe7GjbyWoh+8xe11/moTlK4aVL
	a+jOQ6/yMiFrOys+PFDa4AJ5ch+ad+mhBU1rx8Baw3ktf5qom4kn1PxfoUTyGj4q
	cc211w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1tcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso11594381eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139172; x=1796743972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=V3QdHFvqeJjqiF2gcY3/QFWjRuyLanRE7+bnDm89WMAGtw/o9gLKOubeZP+7aqEJS9
         BU9nxNclL2Bd6iNHK7ks4hQdgDxSruqWgYGYCQAo8i4SWrdugFd3wgRGRztjXPwKfZct
         Rt8dg/DlPjoZdCVGCDJO7qYb9L3fCn+CvCweSQoNWbCJGw4NHdkY2JVSU1qvEqKCGAV8
         6nw0SZrZ88dGDq5fyAuHD7Zwy8+WU/iz5wVA7dJs3bkfVYtm20eMSQLzxTRjfPsoWGVy
         yeVntz8WoYEdcB0YPpCq584Pj0NVuiBm/opAb3WET/tWS4TYbDTNaWazur85RIXQoYOs
         ND6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139172; x=1796743972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=2x2MSBYOR8BS/NPhK6IMMhXUD3gwIoZyVZbFJmGyriuriv/CtdXxJ26Br+Ne0w8bKc
         6YQ20DmbSgoz6kLx0ErtelkTu5NMMY/j8FmgZe5p8fZBtCQ2mtIXqLfAaq7xWnuN/erN
         CTQwyy7KMmAEQAtb0VrOd14xBDDj/kGq7BvbuU7BUWcv2+44Bu3VxzQ3vAaArSbnfKbS
         Z/WX6XTDxp95cCXkuXMjXK+ur/SX5/JMefsP38NhydMlXseNZJarE8VzxpqWDh772c0R
         rAqLiId0q1TfGhGKMfU62B2XD4uWkh+qATKDgNj+z0E2jJltm2LfmTa/RBzsOhkV/Umm
         0Q+A==
X-Forwarded-Encrypted: i=1; AL+hErEPjZONm7ZQxdKV1ga2S1yCllCqAfqkRiwOR1DSRKqOmG6SBfgUibxhwkPm+ivg9b0tJpnBlqNijJYy@vger.kernel.org
X-Gm-Message-State: APuU4Z8fI77u4VJvXv6Buiuy4mZsahyy9kC8MmhTT2I/wOLOAiF1wmHR
	ZfaaO2kAJi8Q6lLmGK6659WyGKF/LE7lcJoABnGcBgbPchVpTUy/qXkwmkpmcZ1Pq+XE26poZjU
	dohxrOSRZ/PkMP9xGANxB3jNKh9AZWGatvqtxhxpY6o7eV/rXEs4bGJ8xMquiS5Qi
X-Gm-Gg: AZFdTZcEVHDE/BpxLoS1OvF6HrTOfamFgiXZlmYWWCAn0Sh/pL7bpnlI2Hpl7GsGR5B
	7PQuTOHEWVMfulo83fENiLF7J+8xW5DBmk4WOOlN/gWjwSQjDmRynrHr1YZ8qeS1dwvHymd6RdF
	qiJ8Q3qBrkGzTDdd4YS7AeJgNRImv5YsfABF3VsPT5OEjAMPR295NAiBokTOlchEYLA+rRcVId+
	OhiRYuGZS8kPq9H/EnRyCRCmahXERoJPd3pAnd+4S0Toiuy14K9VKSlf57EsBcucKPkzn05hvn4
	rD2/5wowaUCmcwG6Svo50R1mGbLdXMZpqS9W7uS0N+g5haCo/JxOCx/hxqvDaHKPo3BIQzXr9nv
	7nJrx5otHaWxsBMrKhgjywcJEBbW3yuTj4TwErEYA3MXuSCQOEciDzr7axn4QUYWzAQY16sOnU5
	xQjPRA
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595230eec.9.1796139171565;
        Tue, 01 Dec 2026 07:32:51 -0800 (PST)
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595196eec.9.1796139170826;
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:38 +0530
Subject: [PATCH v5 08/21] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-8-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=GbBlFzcl0RbfTAgNexak/oyEDWu/ctyD5mqyQhwg3ko=;
 b=3RahCnBuYdgIbUKldEJGWwnWw7cHX+uTO5SHJSGNXbji+LTYjwAgO8ZsOfAtdzaKInyKP9C3w
 kF0XTfI3zaqBL62tl1ffzD9GnllOL6RyTNacA6EMtrOXfA9nAwqaE/s
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 1nPp1VFSiXThKAto2g2bQgqVqoYibhQ0
X-Proofpoint-GUID: 1nPp1VFSiXThKAto2g2bQgqVqoYibhQ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9bDP/and/cOn
 P5Pb812CYH5SOCpDlnzCbPnYjF76nxttx2sRkmrfLJqoJM7aNgB7Qgg++gieRYhLViYho5ix/pJ
 UlMmNF4gPZtrSDWa0NXlo1MM1b6glFMi4S77mKjH+fprhtbpmuRj99ngBDm7zCZs7Q/eBrT0Gdt
 /ifyCTx+m16SAB5ZRV+3KTesfj0ALvLZhvFzOeBv0U3vq2t7L1cHWVHieJ9qGlt9WKS5rZJZS9M
 EhrbGpfGdeaeIfPNoe6ICQPiSESubyaalVuDV/GjEIvRES9KLp/gfpxrBlWMbsjZe7PoBWxDA/A
 uL1pZ2Btux/2REJv2GT2nHHddf+83COOqdwN/uwJznmerWljTi7jNt5z3g82TV79ypPfIhQcolH
 BiFC8AKoSy1eRoYF84YcisVdXK4a/4uqgG3SFNLy3P0aUrMj1rOyBcb0DHaX99oyHbcKAaR8qFi
 g/cJmBCTq015IKAfWHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/elhlKQPfWp6
 UJlOOTRrVvtPlI9gt/evJN7TApCqfoHbDoG4QCTOOnwtWuNqnUtL+OvcvHQuw7d27zmAA8nrjDm
 iYPmnre+LbtVdD825lc6UC433XSVN4o=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee8a4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IeQ55TmpMpvzCWFLjAoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..3a368ef7c22a 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -3089,6 +3089,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		slpi: remoteproc@5c00000 {

-- 
2.34.1

