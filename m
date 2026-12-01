Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133933;
	b=k53BHHsSXUyb0jK7fMJ3N14+Ja28pALjV3FGrC/hoCvXCphHym3mvXHBM08WY3YbG1+o
	 EAJTZbfmFasM0b/TQ9oVodTUZ0tjOKKe2Z5nBCFSTL63uEvDcdhBwbeMv5ACSgeEj6phO
	 uoJMDLCFqlzNH/wQlN0WjpElY150u+vCCc/jxz+evy9hjlSeNguKOdoR9igSe1GvwCr+H
	 6OdiGTzMCH1igqRMS5JpAajJ0EA1xxP6n0HFDVWU4Hja4b/vb8CDvPJwLusDSGrLN3act
	 OSjJ8v5QQfvh8sW7L5BUN19CH9ENJskxTTZiGqooYnn8jLobCuEzydGIehrgWDarppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=RPWOAaCe+rmxL8G67fL07VwltESVM3kZZ8lXKhJdaEFAXWxf4Pn6FZL3Z+zajUoBStPb
	 NZo7XFrFeIssYdGakQUaRHE2FO0rNM0+GQh6CshaO0e9N4bpvO7gZ9akOJSikUarJVnJo
	 gBdFpHoiq8mGlm/IOtCNSWaJ+scGq7/5I0n4/4C3ZP630UGcu85z3sxGUfkRcrS/mZX+/
	 FAJ9HGn2aIb5MLvMJwIyVoj/RlbXElzUeiBk2bHw8Z9re0YMfeRiX+LZsxKkcol0jyzMU
	 DAARGtNU0tfi4uESaVeO21BMIUickdSoho0/4VRPQPMylVZpD0JGkKZR9rLP40fMdsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecXSdaIT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8p1firQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABD5606A699
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABD5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecXSdaIT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8p1firQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1exj1722750
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ecXSdaITtII9IvKm
	pD9JJtr13+Oy0FpaOG9CodFHCguIWYhi9rskDdOFTjzVahOm/YKqX64xL6RHythD
	WgRC+hsFns7JMH4XGJAS9GkihnIU38YFCD/7cirI+20kXSYBBa0ZJKpyxjNAmVXc
	KiAeOvM2r/SsUIRensh8I+54hdlmDaXz1YSSDUAjHUQLtgNdafo6ylqoR8uvtq+m
	yahO6qb0tvL+Sac9K/+OqtNn0hcR7wqSpkSNwKmoefHv43N6XGiVnaWwYaaBOI8p
	xpdPdmVqHzNaCMcy1aFQ83VfNDvSXub1GiwyU58HP9pE63sDTlAKjNpViUA0eT7T
	Mv7IEw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkmnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:05:32 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836caf085e0so150214907b3.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133931; x=1796738731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=Z8p1firQ66cyrhasRw/ApbxuXZ3Ckh+8PbZMLD8as/SrkbEbTQswjlX4rhr/z59gnU
         nshVAe26EAFrdpQsL00u86UvKqi2KtlITs88ROw7WxG4cLLwBHgXlCGKWPy3rBfzOPaN
         tuP+I3dw7AvmYtwtcbdwd5WOdA49cWT4P3CoEzFZZOuvEx0yEBJ+xjihclopzTh4HTNO
         6Wp21de/7b0g5JVJ/V6Tmo00DtWTk7JBKs6F5J5Ty7c/0XSjyS+2EhY+QkNFLZYEWuqg
         E0t0pS5pXzttohg4UO83fb5icprJ1+/6vDA6F91rVxkhf3CTHgU4Z/VHCM7rDBAHZ/Pa
         61Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133931; x=1796738731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=MrSfoh3D/Fcx+jNW61bWqpQroorsX0s4soEM1MWn4GlN0IbQETFywR0Q/9BrfCHDR0
         hvNq8KcstXaJ/lf8JkOD7lEt31e3hKql2I/x5M10oHCeWVQV5Aw7cAx0ufYFPUaW97ic
         19RbejGiNjVisKIAKoYStMlgufb6KOiIWE8FSOm6S5DByjU6Qc9hJTHdQBQKKCshIha0
         tzLqre/lNUx35JzszTEA6DhHPFcz7T0h8k3bWuzYwqLm88D+0f3HxTcpH7PASj01+SCi
         eBfRzh7VvTvIe4tsxP3dlEBjih5YPgNmzWNZb1IgTcJj+GjapwDtgdLNmlCMCK1+aE0z
         RXNA==
X-Forwarded-Encrypted: i=1; AL+hErGvWMSWfb7Klx20PJk1nfoCTXhlEGRbX0C9dOIc1Jko8e2GsFE417v4MJWV0AaRX8eCmbOzg6ccqVBh@vger.kernel.org
X-Gm-Message-State: APuU4Z+CxQZUW8JgAvG6ueZnpul4tLBRRmql3OEGNZJCrJq9Oppyug6I
	LA7KKaThKWTEcLc4qHM4dsh7EjcvfgDjGJDPSB2gPbWyCm3uJsYipcpl8clG+4N0c428RTy9O2D
	vmamBMpqxsvjbUvGPCY2+b6GHZUmLV0Rx2DpbVa7zOYdx+Csq4CkAnMXZ6CqXCJll
X-Gm-Gg: AZFdTZeZFUWMPceUucJ0YCYETR+r/6J/2Uf6GHsWHc/kO+sOlFBEwoh1BjWw2nbt41R
	oID1rzC0aVVZKnoa7ERcsNFa8VqvoFxXa5vJTspMsw0eiPmBO/kLtFRvg5r5ZFLppQPyOteSRB3
	D2pj8BT+bHt2HHU3Dr33acyOMsR/G9ZBPyeLZC8j34wQt1Mm4F7cxfb6zTcFzD9gKBzANiM+HNx
	nyU9yJnN/C/xQpYp5ogPhhWMhdMEtD1m0E6IwAIDiyxddWbFkmFTl8LMYmpcj6AD7PbsrpPPLTx
	jxWT/mDJM4CmnNxngMQ7StwmnVOUse8pwjh7HGV/iCfemGceWK6t8V88VZ86xsj96eWe3du6JiA
	xfjYSMxgsYJTnYH+qsqZC7QnvLrmdNyXmVy+DafwXoYc1mH0w15jDSLkFt2yNTdDso13rX+6V7y
	tS33uG8tJlK7vFl+Kelw6wbKwWWFC+S4nLZb2jhULtMt4OC6khPd9PKD1Dw5AgTObOtsslz8LUh
	05FK5aLAvXRkA9i7VhKtRjtzI3E
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820586d50.31.1796133931018;
        Tue, 01 Dec 2026 06:05:31 -0800 (PST)
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820439d50.31.1796133929997;
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:05:24 +0100
Subject: [PATCH v14 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261201-block-as-nvmem-v14-1-3a07f4ff246c@oss.qualcomm.com>
References: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
In-Reply-To: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ed42c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX/EBH7LCXBTWn
 n4dwDjd6hM7sZuglOaaolbd95MoOHKwIFoPGznzG+7BnXhmKn1bKKFkiivu5+83TGigm3PpfxTj
 zNoQrakhxlvygF22SAIRPy7g8R2pQBI=
X-Proofpoint-GUID: doA-ve8ZbZ9yPaY_sQI8dzXOGCMb_O1N
X-Proofpoint-ORIG-GUID: doA-ve8ZbZ9yPaY_sQI8dzXOGCMb_O1N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX6bvV1h4WQIHV
 dqv6YbAGtBmMOlbnQmTs+SvnkYowKbK7dPP+fZ/iqx+vdRTOCcIvajFjYVnhJqDSIwxg/QSUepW
 2RjTzfN/i2wkP0HTaStJz4yczsIBH/nQ/SW0LlbesdDWA5Yu2zZlXEUF8VZ1ALVoyvqV25kC39h
 ABD03peUnzrd7ODldiSYsZsLvObv1OzYLnSwz19IaCwlnTvJ5Dd+1QM/naZCGGLyztGFzWxHvjq
 v3mjfaeTqhnjkAv7E+Ie7fX1OrQBCCrhRIPUQ+RMoc6oivwts8cQle9Pz0JyneqegUyucp9siaZ
 SYJDG3NKPouawz0a3dPoDsyL7DMOvSsVi9tFPdP4Z+WBJGdGu6a/zx3PKAFrTLVrjPaVEVyKArm
 ZGU5EU9lrdcTstY9wegS7oC66GqSff322UevayXnwkUSR5skMFzdzW9Q3w7dVNTo8uiCn0YXGzA
 VxTJhdNz7uqoJeTF3EQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010055

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

