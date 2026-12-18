Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608596;
	b=Esy5crychztqIYwbhBGkfxNcwXDfMR/Mbbb132amdgBWd15kxXGFLVz55ukbjkJ8OwQE
	 LrqBUvJdakAx8cdBUN4RuuE3Nom7AO5BHwG5603RZze0lTbKSgUaWcHYcz6fMJ6WHukUw
	 RLigC8kQvVAmsj8jeLRZAEPztA/PeXEY/IpUYJXd2Yj+6Qe7CDLe/3XDgDO8yu72fGk/2
	 8G/suyHp2d0b8V/bk17gCTy24goVbvWz8TKr3RriPn9K7r/C+suFxLAGSbtOvNNGcaLIy
	 Vg7AkoE5E1UkD4iEGfd0HyriO0/DJwQqvUZfkPXkwr974bbkofwLh+aqe3XpWHSeJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
	b=jP6DIgsBenYeKmSEceneNTLC9veV80mBEOGxaBb8Xz6TkdLCVOMTKaCfDDo0nDKSFfXn
	 xC+d3bYH2ToP+TH0zVpv5QILROd2id21cj/pA+nDbxWVuTyj9mXhpLlaZat8kj8O0F8V2
	 9ZTBcpJMGMBsD69o+YoW7Nmcp/Kj7S4tQbV15G7llXoBGCx9H99bng3spfRF//yKqFDkP
	 UxWr8SMsDrAGWKVfFwWJRTioN+u5he7CkBS2iNNq/e06EgL7VCaEJhMilsi7iRXBr/mJR
	 uvq1eF8DftW3jIwx9LaloWUPXKLxa87+xTJswSzxHykc/xDt3NBqp/AmWbi742MQQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3gXR6cz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C4KuXWO/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47396606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47396606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3gXR6cz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4KuXWO/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbkvU1925481
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=; b=a3gXR6cz6lZL2dFa
	pFz3c32ATQT10AjnKJ+cG+ul1PEBQqgC2bxBaPyQLbxqXM5oUQ5yIcWk35VcO6ga
	9g0XmR+xnU5OFC4UxbjEqCnkd1XDbLo2d9nq5yS2YeH8wnH08Ivx9xmWTZR6N2Ne
	akeOf4EQX0ufxzEqazWARXOjo6Y8T6S2sHkVFAqOZOCZHwfStuqvmyXay+y3iEcM
	Aeaccx29kAjrTeYlZ2sT4vCXo2TyIH7m+ClYgk+3FzAGrObcsl3htaq0g0/x7uIC
	DgNJeZkdZNAtr+zdeYFbFzEYdxxYegiFkvMdBlryiOzDDkOX768NVgyhxvYqoWO5
	0vr42w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rqu3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1716939b3a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608595; x=1798213395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
        b=C4KuXWO/OxYO+EziW6eVoYzkrA/Q7SKLxGx1Drcu1jYXVLDI1l1shvZuSY0HfCxNu8
         OAEzEsWoPdZkvX7jFrUeXrswiq/F4uF83bppdXE91DIWT8GtpAHxitOlKBf/MwBQ5RaA
         In/gOtqVy1TrcR4e7KqWEpkAOdH0yr/czVFJ2E1hHXeB9irTZufUzmEwgzC31fYhnBZz
         UHN9euc7sGN3nkJp0isqOdqMepmStXYrjc1bCASR0GpCqaEoHpiK9PlEGH/tmRDLsnJA
         r21ua8GiNN14reca6ByOq6tQOssKaWOJ63ArFTDlANejq2FFkjgeLLTN727KEX/Kxe60
         ZbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608595; x=1798213395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNtmgOmCll7+3LCSa8Q83MEABBo9iCoIrSHhkNfACqQ=;
        b=PG8ac/GOh7rBbgfDyus5HEnxpwwXClBveOMkAHGZVxfJ1MBdcd5Dm1JII+gPDpUJBh
         VCp/W/j1dTbwt69mUKNc3qXz7Uhm2FozLIchJm50j3HmvBcCgxSNmNzqZmd2QkXl+RO3
         4Utv2Zw67neiI14xuK6PEYdoSkHGhRB2P0R2uhxaSY45a8xi0sKwo5TkK9WH0DlTaueI
         Ul4DT7oS8SR7zyp4U7XWNgEgZ/rV1AeIVlNuzBTYoVkbubv1wDWfgLPgba/szNPTaf7Y
         Q+tZFCMhzMwiJ1oGAubZ/Ig743iJZp7Hsfw9O5mtejVtleNigwQ3NReSpv7OAqQFmIU1
         aXKA==
X-Forwarded-Encrypted: i=1; AL+hErFQwStAtEIA05t2ViTzK7WhdBLZIEkWKBtzzzU7HuZpFakH6G4EkAkxiPuiSy5Dc9CxKxM7iluYNIHa@vger.kernel.org
X-Gm-Message-State: AB4q+uFVbBqzaFcGrS8v9SWG//y9tpll03Cwv8lrOR2eklB08/wWJYFg
	bbdRWZXdtR6h2ea/4aOEZYKl48G+6VbCsQ92QoydM8Q0XGlrrPofwhLPyUL8f675jLikafAzsEu
	YH4lyk+cIROek6T61SKd3AmNEE9jDcstCYHEcpfpikmXVrD5r1qciZIRftrIqLMj3
X-Gm-Gg: AZFdTZeDp9zSR+k8Ni4kXG52K/6hZpYTfO9ai19a0an7gDPzZk4/uOSweBtUNTQDZ7i
	xgOLyALHJRjD0wITTjg1Zvvt12PeQI1uEP9drp+pypi0YaLKbLya7ecwqaKGcTHF9BsIkgeSMOi
	Kn7AUBUmzpESEmb1XfnjVRxpsnOaOW6gEvhXBHjCojoqEvSGyV/+Y/z0VNGezmAYurW8mIDaVai
	6BBJXqlDHJGunfPMo0rfTP73fsGLc+Sw1LTRMh3/sGQ9iO0yZov1G3H4dvNnnpXUeBMH5M6EKFu
	NaI68LgVPTHayCB6BdWeMjlHAS56q6aNKMHnGGvvJm3tAlqfM3ZTHxc0dYfv5+HAl/oq7Na9qFE
	lryPpktmPzVkKGpZVjNDpDSDvhUBsWOKNoryJy1G1qvpuRbIWzTyLR+00zCO6HUUdvWgcdOpM9a
	a0gqNP/m3+hifnEcK2LQ==
X-Received: by 2002:a05:6a00:4510:b0:8e3:fef9:e18d with SMTP id d2e1a72fcca58-8f22c56733emr2263573b3a.39.1797608594816;
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
X-Received: by 2002:a05:6a00:4510:b0:8e3:fef9:e18d with SMTP id d2e1a72fcca58-8f22c56733emr2263544b3a.39.1797608594331;
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:14 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:00 +0530
Subject: [PATCH v5 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Document
 optional global interrupt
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-1-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=1137;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=oHVmThEyEtYpwVuUKFQSIyS8bTgP0H8nRjqeWT7I1dI=;
 b=Qivnho3KGpdVY2AHLaVt8JNihw/uocL/lOTpWfTgWQbBEaZAdsdkiWEE/CTqITfzpFWkuf/8v
 1A24DVhdhaZCpERJZUGTF0kQQrd1xKDVvGfnZCMrhrumegkmNK2AjdG
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: qh6t2V-std9ZfYg3F3_n-SDNyUAnYVBL
X-Proofpoint-GUID: qh6t2V-std9ZfYg3F3_n-SDNyUAnYVBL
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b255493 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=0iyuolUq905S1cVOOIUA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX3a8jIsPVRBoT
 tfsM3aIt2me4IDRvYs17AfPpd4iNNjUED6NDaOQf6q22Xmso0rXJwIHnWLwNVpnlX+Kw9ldefuD
 aHym71Qf6jSRLhryTtfLLDJH0OF1+ib8V0/czLXHnozgCIvoKfKcyi9G9ClxK99qj+TrCmAhci0
 Oq9to3MoiAL8RGux/vBT/mX+VYlrh9iUaj26SMxih8+yCZGkFFtTeuKXyCIK3GA3WYaNhohSfAq
 HWJJSzOvXLEhV6afM/ViiANgwf1XFr/h5AWmEwCrHhgt97MhSPlCeRu2EtYmtyP7NcJZsWEaT9U
 XYGkDe7nlOTiJxLomc7inkYMcGbJB8EQ/31Tl54FlbuinLfi8LSS0J8prDuShQDlepiTXVYErs3
 70IX6zKkqvTjpzOIaHrNbsv9qg6aEwaMT3fP0eKcnLFvPeqKnH15y8Ov6JF1hdIKWFlbKxbF1+L
 XTLC2aLl2XGeX3ny6uA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX17EgF83VjcQg
 q3GVvVeX6KF7zLTt7xi2rGovPL1ipN5XNbHG438TRuphTPNvjeTrU51qrpVdZMFGGESwkhcO57w
 pngYHuGmv8emO3rx+pluS0poTWs4czg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180062

The SA8255P PCIe controller provides a global interrupt for reporting
PCIe safety errors, in addition to the eight MSI interrupts.

Allow an optional ninth interrupt to describe the global interrupt
while keeping existing device trees valid.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..fb99741a1e88 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -36,9 +36,10 @@ properties:
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +49,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

