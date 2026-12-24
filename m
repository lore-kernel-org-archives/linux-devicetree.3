Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112938;
	b=kZD15657f9CYT+U0ERgibBun5ABmBI8OMvq8njsIb5fdWj/rZvf/Qmg453TRo5KitLJq
	 0B2dZiSeVZCN9ax7Qtv3nXhlQXzULEX5jtd09nP6IZzVzqQZzL+dN83ZUXaYEzzrt0haq
	 TP4CC43oA+YAB3y7thh8B5xZkzXDLi8LQjRvNAdQvjRKxxcd0eHEFnnfWewDA9eVyTLY1
	 Ww3BhWIgs3F015iaBTTtMfgMTjyA8NhWmPakodwtRaUAOMQl92jzj46QchDkCDW679GpJ
	 ivD3tkEy69KNxa/nJAICsZt7s3F5qbo3MveH40guAtJhVYGE/a3t9Mi4HOh175y/gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=BUrwHOI6Vh5VFuE99QyfDz1uCgli+hV+ifPQ9e/aadrlbLXVQ/wqoFIfMx1s8vQmgVnq
	 TarbfAWB/SQpBWxekVQn49wgW0y/SFNpaQHGDYauk2pSYqtxvJ7EnKAKJIZL7shDV+91L
	 yYPatg+bRqoPOzs2g/hCY/uKTE9hVWegIskJeFxb4JTqoZY8bjG4V4p5K0OvK3dV/pIlB
	 Hf52/Sdg4MQ7f5yrSopHk6Emul9dPBH8shsltn6NifLxeTpiQCsPigo/jrSHWT5C3uo6Y
	 JipMTnXkTJnSA+Ig8sictgpBreQPqf37ReJZ+Yx2MfZx5Ad3Qe9MhR7ddnw68VR4XLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZAuVeKg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0101606A333
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0101606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZAuVeKg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93dU0143035
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jksf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so6143670eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112936; x=1798717736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=KZAuVeKg24cd0LZKTVUFZ52aKP0teO8sp0/dJCoHenSWr4GZrtkDVQXMbo9M6E7H1V
         tSZQCsfP/x+oLCHHOasyXdm/+j48HZvwKGHKqaCxoezKgADnO9a0V8ee8C7eB/JLEe1b
         ZctuFFBvGxibHBBZDMn9iMdFizWdQfr4WBVH7y98feVBCKSRnVCFs2WHy7mq/Nt/dPyO
         SHam4suSJTJONLhG5ELxC+qtwutYubmeEOJxJxbwMpmSwR4UCR0/hF1rA7bUQIjmD97x
         xZI+QC3QBmJQcbbKZ9fEqd0ml800feKf0YO8KMc1Rpbk/FrnOiNd5vt8N8LqqloyQMtD
         xLdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112936; x=1798717736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=HBR1wjKex9kG++bYsfceGnAuhcgOiuVH8qo+PXuqLHOaBU09TN05DBg0ktbIxN3DSk
         ONzUe8raahHBq96a7BVU8lYXNhOhe8XrdZHZ1htJNeCpDHwZnX4k+P+Cv6ms+3GizGzE
         I8ZI9j5TLb5GAjaEqhZVmWTY8qehv3rNNUJRX6P0oEQCYNDegujfBvRPHO8OsNj18e3S
         rblt/Hax7zLQY8bk81jy9qLwrXTrhdDlVY0QVEtAMZE6JAJMh2MVPMU6ZJfS/mlLsNnm
         o16vdpGKMNgn0VM6VHozud7mRlg6/tZyll8u/X9PoTGFqu777bl57F63dNvT7ddWQzG/
         LOjw==
X-Forwarded-Encrypted: i=1; AL+hErE0Kk2qJoBQWiA5Yj2gSiwX4CLAIQn5XuB/PXxe7FLVA5695ba3D8IGF1QHwlAs7aPhu/PevkraHL5Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGpquy5xMbwhqciyJX+JYr0RnTaSJjRgrPAjJZPdnhHQ56OSjji
	E3Ydt3Agaz/9AcK3XNbPjIFu0ZvVEWTKLJ3q6ZskXRQGyXCLfAUM3tZmDhg5C20ZLrvpMIEd/Sd
	lydZbtMe1yI4hgZOWT7+s7KvN3RO5KGvmn0KLzktqc2/Qj4AMzfvzi2R+wyf9ovQu
X-Gm-Gg: AZFdTZf5ouqbupSnIxLfcZkqJh10cJrdXzNWrZ4X3ZHmfXjSpjj1K5IXP8p1fDKIazL
	diZ2FA6Vs0PMviG8FRNdnELlTC8cYWl/+Lp2SJdxREDEaM9ce3ZZ4jT4UkB0MbOAsnixeNWuskU
	BBngPbu/QXUm1a6RzzvbtqCxDZ4fi/atdVpmhUSqH3pN0ql3uoQW9h50pE97g+ecEIV17DSQ8MT
	QnGwLl2BmT1Tzw5+qxzkXj1XqiJrjx66gpcjT6LXE9VwlMN5jmo7pWPdD8TS/vSn41OE4e3R7Yf
	fawplBDvF4v+a84mQJsM2jpLZOhXYSF8oBbGsJ+GQdnnL2YcDndm150EH1196tHxlb0srKO+t5g
	34an4Wt4GzKcO6RBJDsBDIRob/+ibVCjJPUphKulwto4FOQ+zbUDP7/ejsmg7fpOPXdWpFU9Czq
	rkEOEoSUCW8HRtWpjLCV0=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867590eec.9.1798112935642;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXxxdOWvDJsLWL
 wVPqjmAxUqZ7dJU6mLs3zfDaaipfQ5D120C84qrVR0r0l0pgmp7vb39cr85hN/c2/TWrvzcKV4O
 stSBx1oMxd0646uSIG20oG15WVBXDsiHNXvan6EFIv5wH0A4bkq3G1CRDaYq7Crm54TGSvkJcrD
 ZyyH5C2lL/xo1Jss+Q9nFPMaRHRf9Fpn87T2AEbfWrSyXtky0z4xZw1GQD2K9bhT6gX0BKoy1FF
 e/OAmb7R9y03NWNnKT/6/SLL0qpptaIKJPEpQ8aF4DyboevPkV5D/XufootFrSkWJvqGfQrucov
 2d1cC8ItSOBb4T8wOr/NkoTNVsbkxEeoHi90EdzHm5Uk7vDaA5JgTHpHz/dmKaYhfnykdOCIhTC
 7+2eeqwXujypdxUHK/uBI3hHMZoHYqBJSt+DQWQSND0WE7+4++etnZK6U5i+me3DYc6AoRDydaF
 IdwLnPCs/qY0Har63SA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX7fxjYR4wDEbo
 WzoBM6nf1mBl67XSfwZOiUj2jkCEMVlCSwG32uWcEBXfrJjiSEVrYbx6W/RZ1VvvKy8apAzCQrJ
 HMj9i7G4YpY8eiM8Ju6QlxAChA9e8kk=
X-Proofpoint-GUID: uJxswGM35iNQpyhWERHCu5N0yRpckAIM
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: uJxswGM35iNQpyhWERHCu5N0yRpckAIM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

