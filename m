Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112909;
	b=X2I4U/r0T5fc/y6iREqcmx3i3IZh/Qh/wRlQxj6TZyv2xgAVkuzE5K/MPCN5O/pskXW4
	 VZWEUH588RqD547XJRlhrBrRQCQoSSu/XPlQ1dmiC7/nL+vgP8dvZmUo9QFV5jnjMl83l
	 dbUuOnqWENPTWTzaX4uSDIHQ5n2+pU826AUcTPeYw9SM/wQfx/ZoN/6rNW5ctOkdA25YO
	 Ya4XElGtNawQJDIXpMjYMOGIcmE79BSgXmCVfhkJSZUdAEoq+l8lifelwtEm697GK5BcZ
	 lR6xH7QmO3kH8c0jisyM5AURwdWaV99t+vhnlJltrJUJ+XR7pPbQx47IA1XwtbvPOBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
	b=NZFJUmtYoPk6deciWAIsZDiVPjxjKi8w451LizutUgQ7KPNd7ID1cD8KfP0BJN6dgNIE
	 lPF4HTdTQ1/tNNEh9W1CVNWa9Xh8ktgxT3987MSCkShokjUWcBZ2um4FgKCHSYHifbDkm
	 IEqgYsPIgdyYKJyBj/Zt6GxIR7YH474WgiIPPHruLGzWhzuLxk/QF94UDT6eo3GYtsbyP
	 V39gHtXghJn8n1MD+CCMmTStowHrS9N6LXqRYZJHkjcOmVTPKEGlvARU+t8lIDyDA2zNk
	 eiRa4VlYpQhAWU7CZQC20FjLIgZEGqhVKcamMtRP8srDD1TAjF/tVcAECXtKIu3zv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCscQqik;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBB2606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBB2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCscQqik
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93X87007745
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9dnAbQfuklhQTy5hPFGNdi
	hrcWavhQVW0mlIP/jZdso=; b=WktlQfAug6NUaAG78wX3wMtzmA+eyepmklLMtl
	XXYsNp/f/3lHCewu5Ue3UJoQuMyrAoYS0nutTnVO6gUSaUJajVZZ6akDgxjQOEUq
	KVaoQ28PTlMe0aF8BmpZ4kQJTb+64dz7Fygu+v8buzvn11FjI75SrhZto0zTGsLT
	hxabOjyO9pixcZ9vcFKTcFO+DTFlZahE05nWrS+7BXmBBgrVhQAA4KeYO3N9HJEn
	6RfYCEiLUJb2ZXluKxo6YpakuFTvNe7qiNghL762mIRlFXGxianLVPoFFWWJRZ4j
	xHh0qie5f1EwlAMpVTkMdBZAwupCDIphpcd517kedgadhXKw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcun87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:48:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso2368941eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112906; x=1798717706; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=SCscQqikSkIZZ1BKgCChu4nZ5gGc9ed0y5AU07Q7Rg3RXvEJ4uAaKnblKIZU96Qrz/
         4hBj7GV/6zCeZ3Mv490j9aWWgL8RuF/1qdioY2g50nP1a4PsArAOGkZFM+9Gq922sHnC
         VKwK1YvPBKgUKTyHRkztQ9wdY/5PEh5T6rxemtxIK53A7zTZeSwtlSpwWpTPbTKTs8XH
         Gkj0DDFaKWfFXqp7pgTRu/n6c/TFyFmLB9Mterx/PZlfUYHjCnLtEAr37PBcGZak0b7N
         m2pmzo6XYwR/0Hf5OkKubE7UTER2PJFMCKASCzt2O3P2BQvOevqWRr/aoj1IJXumYFkS
         73nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112906; x=1798717706;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=q0sNBrXLs8CGCZww6wDFcqkNtQZGOPkBsB6RpLWb4IBnsZ52PFNqB2kf1g7kLcGgQU
         Exp4RV55CV2AwwiyA7LhawlJLP6lfPhWaKapqjs3XgsCYMwrCA0pglONPcEwlgM3qo/O
         6B9FzCgV/CsDC0vAOf0uxrpB/oxw1CBuFZdriPZpOJuxr+McpTsa7zaCQfX5e6MvwYcN
         JE5IyxEMKtC5hzIE5UJTzDjJMoLDQopKthyUZNklRG7hQHBZLdrE8JB1otFu8/H3ZGMG
         sgJcKtSF1wd/SUB24zEMMQ2UVrD/XUxQ7M6MYYl/kH4P4SuPTzqAzEK09hdXzhEXu7cC
         sHyg==
X-Forwarded-Encrypted: i=1; AL+hErGCdbzVZHnyLhBjC7+gx9CSA0NZ3jcdhzgCZL4CeUA1x3mEkXwyz86P23hEOQJFy/l0xrlEqSRX1FbV@vger.kernel.org
X-Gm-Message-State: AB4q+uGsp2EccbTapwP/egF4w8JC4tOzsRWdyJzXQL6DxoeSXDIVspcp
	HkMQTgEDjJoW0Uni3PEWr15k7O+OxTf05PmmEImAbk6DnYmdAfJQfHlCTyiyA3CeNHhFsSk2SnP
	dGUd+zm9pqDXXiAr0ssElWuBk+Peh7jKmxqxfBMaLoKit3u2vrecCMULOyalM4OBe
X-Gm-Gg: AZFdTZfdXUEVpaA52WnfIdSa8WqRhJe0+0vxlr69Vzc0dVgGkR/DjUQp1RoqNucnOAt
	5BP0Ndp28CZWowxbverMZEK8zNJ470cY083ccPY87EIVaBsHxI6Iec7mByNuMG2a6gB25XrN0j8
	duzrpBqyDOtq/45kRUc9gO+3XrUM0dVuj2a+5dynC0dsHD9oG9wGOXJ9zGIFR8yWm6jT4rNaern
	THldkKaxkTvXYchF+PL9Izmom+kisTe6XS8Y4I9d5KzaoNy42gYKs9LSrbZTWHlO4SqUyVza8Pq
	KEkKXDqbs6s8de0ysTCPeMA7IaSOaTF98PctHKFHFo0iXLfCGFXFzZDEMfcrlxP385vRWybgAz4
	UswI9/SfpWoCf6HpZkThExVMcrLvugyK8Do+br4CfdWib9RIEOq48uAzUmX/8YEM7pJEMh65QJa
	AhNEI/4qmUhckmnNCsFNE=
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733086eec.20.1798112905604;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733033eec.20.1798112905052;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:24 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Subject: [PATCH v9 0/4] of_iommu: add support for "iommu-ranges"
Date: Thu, 24 Dec 2026 17:17:37 +0530
Message-Id: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFkGLWsC/33OSQ6CMBQG4KuYri3pAB1ceQ9jCHSQJkK1lUZDu
 LuFFQt00+R/w/c6gWiCMxGcDhMIJrno/JCDPB6A6prhZqDTOQOCCMMYUdhoXTvf92MdlnaEVSm
 VpbZFgnGQ1x7BWPdeycs1587Flw+f9UJiS/UPlhhEkDJsqSS4wZSefYzFc2zuKo8V+QGLmfjWY
 TsOz06lkOUECWoq8sMRG4egHUdkR0tUCiY5bfnef+Z5/gJL1NrYRwEAAA==
X-Change-ID: 20261103-add_iommu_ranges-549cf3fb0867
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
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112894; l=3869;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Vmccxr/JU99a4g23lIqcCJ85a0+fabiuO5x0C02eQ1s=;
 b=cj0oI2wqj/zeuVNky/OwUCSuDhNpV+bE/9MsN8C1CEbUnDawEsuvWtaPd0AbESoEBU8uQzWSW
 BhVMsF1TmIfCTQD+wzWvmIFHLFxtnfMsYSFsFIvwn8SzPfJz5epmACY
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX5VAjN7NFipm3
 634OhWbYuEn7bCXkoIyuLV8FtNwS0WHVcxp3gq54/cei2ANCDOmBUVQ0tLwHMJMAuY7O9tTVc3x
 HKrmPDvdKmpKlAkbvnQYSPkHuXxf+Fc=
X-Proofpoint-ORIG-GUID: wxgRcyB9fJjftMIDSb-ya50szDUwJHn8
X-Proofpoint-GUID: wxgRcyB9fJjftMIDSb-ya50szDUwJHn8
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d068a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18qFwLbqBIf2JpEd1ngA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXwJxRUd+4DxNG
 5cpnmz8zL6btUb5EHEWheh40jNZdPaK6/O8Xh3UmeT+5LcO70YxU8VVzUQMzmJU2gKHHKpFKorX
 71QDvE3IEclOyITUg25x8IYUxIv1SWAAtFTWfYKVOb46un51Syq+839NYxvqaWVJJsTcSCNlT7a
 ziBXY9vDvrznsaoEOfIDrmJIwR3S1RvHMV/xCAHFwqIzi63Jsgfz3wgYqnJmlv3rlo2JAhXDDDV
 dtb5d8F4wkMvI90xq9ifpv3cNJyP8l4qIWApqhPkCjmeBB4zaNPRPR1tPa4Cu5zeS4DyQk4WGm+
 NYmML70zJl5JLBxJ5xFW1eFp8ub251H7Una2n9+hZw4n8PgBRXg+Hr/2AiFVg4/TCAMDPKpMCjf
 6vbDc2ahyUtQ4wMOznilz2ckdPcAkABd062WjvfBTNb5XYftrF6FZF8t/TBzLpQlhfgqTcBLGF1
 dGnlSZKwr2ND1ANYyIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

The series adds support for recently introduced property 
"iommu-ranges". It adds the required checks to error out for cases 
which are not following the schema definition.

Iommu-ranges was defined in schema with this PR
https://github.com/devicetree-org/dt-schema/pull/207

These changes are required for following clients
DCP display controller
https://lore.kernel.org/all/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com

fastrpc
https://lore.kernel.org/all/20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com

Iris video
https://lore.kernel.org/all/20261103-vpu_iommu_iova_handling-v6-0-e4b6ad864f8f@oss.qualcomm.com

This patch series is being posted as revision v6 onwards, since the 
patches were initially part of the media series [1]. The patches were
moved out to get review comments from iommu reviewers, which was 
otherwise looking as a media series. Happy to move this back to media 
series if anyone have any concerns. 
[1] 
https://lore.kernel.org/linux-media/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com

Dear IOMMU maintainers,

If there are no review comments, could you kindly apply the patches to a 
tree and share an immutable tag. Other media patches can proceed with 
that tag. Otherwise, if you prefer to have any other approach, kindly 
suggest.

Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
Changes in v9:
- Addressed handling of PROT (Will)
- Dropped iova_pfn() usage for handling pfn for IOVAs (Will)
  https://lore.kernel.org/all/20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com/
- Rebased on linux-next TOT.
- Link to v8: https://lore.kernel.org/r/20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com

Changes in v8:
- Drop patch#4 to avoid ABI break (Krzysztof)
- Update commit description for #3 (Dmitry)
- Link to v7: https://lore.kernel.org/r/20261106-add_iommu_ranges-v7-0-5c0f72083e52@oss.qualcomm.com

Changes in v7:
- Move the "iommu-addresses" behaviour change ("reg" required, non-direct
  mappings rejected) into its own patch before the iommu-ranges patch (Bryan)
- Make OF_IOMMU depend on OF_ADDRESS and drop the #if guards (Rob)
- Use resource_size_t for the size in vfio_find_dma() (Sashiko)
- End the derived trailing reserved region at PHYS_ADDR_MAX - 1 to avoid
  overflow (Sashiko)
- Add a dma-iommu fix to protect the IOVA rbtree anchor on 32-bit with
  64-bit dma_addr_t (Sashiko)
- Use the "iommu/of:" prefix and fix the subject case
- Link to v6: https://lore.kernel.org/r/20261103-add_iommu_ranges-v6-0-361f3921a133@oss.qualcomm.com

Changes in v6:
- Addressed sashiko comments.
- Addressed comment from Bryan.
- Link to v5: https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

---
Vikash Garodia (4):
      iommu/dma: Keep reserved regions below the IOVA rbtree anchor
      iommu: Use resource_size_t for reserved region length
      iommu/of: Make OF_IOMMU depend on OF_ADDRESS
      iommu/of: Add support for "iommu-ranges" on a device node

 drivers/iommu/Kconfig           |   2 +-
 drivers/iommu/amd/iommu.c       |   2 +-
 drivers/iommu/dma-iommu.c       |  29 +++++++----
 drivers/iommu/intel/iommu.c     |   2 +-
 drivers/iommu/iommu.c           |   2 +-
 drivers/iommu/of_iommu.c        | 112 ++++++++++++++++++++++++++++++++++++++--
 drivers/iommu/virtio-iommu.c    |   2 +-
 drivers/of/address.c            |   2 +-
 drivers/vfio/vfio_iommu_type1.c |   2 +-
 include/linux/iommu.h           |   4 +-
 include/linux/of_address.h      |   2 +-
 11 files changed, 136 insertions(+), 25 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261103-add_iommu_ranges-549cf3fb0867

Best regards,
-- 
Vikash Garodia <vikash.garodia@oss.qualcomm.com>

