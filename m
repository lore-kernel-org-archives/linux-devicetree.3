Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003466;
	b=zRbbjTMdZ1QFNKhO0w27gAJYObhjsyG489jkAjRwBCrc+b+wtU+FIMrpZQRKcOysN2Qd
	 F01fUIHZR2EJ6vB/M160DExn1+3tzjSTFCZ/CLzB/Bv8a0V5Z2c0ku6Ccw8TJ5Qi5HsVR
	 dEGdm8IWwlGlj18+3OLwvxhGpWQetJPexk/Bx0903HsvJj2392KowHeUwX2ndOtHxE7qo
	 MD2UXTRyHRlZkJCMOhnlbxXnDOtOzSB96x5Gai0j+gMIteFpAbKMCUmPtYiWkcq+EuAm+
	 1uvjtyuZRUeyd1hTpxsFHb3rJMW9/6ezdAjG+uptqOsxTRWX2O85vj6+IgMwp2rlN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
	b=fvWdbFffdrqH86Z2PEjW9z1pJOqLGIRZZsN6YPfr8+1mbtb2jKFvVifaKCiWzDNoJmIU
	 dfkKcfiw7OfVvOlpgQLYd4D6JFVPtH5VhaCSj29jAfIgdftOJUHhge4Q8/rTbiK9UAtuC
	 wW/1IbOms/AUN2zeIh4/cyQvBsqSwyElfs9dBKMxHhpLYyHpXnJJlEYwcCdnPbuNsOb4Z
	 Hr1dQM+DPFQGU76Lj+8FIi8G1BnhpP0y8coG6HeUCNVgRYR9g9P7bBvp4WqPEfv1AXs3Y
	 E1j6t21el5cYCtkS+kaQic62sCnX44W9uAUX1Wzu20m8P47rBG0me7uQjyUzezpjTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbHdaM5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4exM4EF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA17606A6A4
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA17606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbHdaM5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4exM4EF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwFun1724425
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=MbHdaM5g71ai+EAM
	of0EjHhXC9/xEjHDWlHviU4a7/IYpPT+Xy0fXog1u70crYvkmu3/WM5UVgzICYDe
	QPLKSbCeS3F1q4x5XsxdL1zOO1yAwGVAa2DJBxPcGjIt4/e+PKwtB5h6FMMsYmn0
	L7T13+owGAxjpq2Z4lZdvQuBFgcgKRNA80EgXuNssreZcaBvxSIdrmi54XH2yDzj
	n0kXeiGyrkuVx4F5gHXF0r5aFT7LgBnEXNQhG9JM/wHyzHQaoE1OkME81YuLN8Le
	fbFo4Kf13bMneMAdt13wSz3vNhA2nzsU2I/nkw827loTxwzwPVrVJk1Leqvnbeiv
	0aEcqA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb2a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:37:44 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso5867761cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003464; x=1797608264; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=C4exM4EFsvLuVQeOZeCiUWCXwZoKmIxsP+BqMtJfVsA4YxCifu5mLoSKMhc1bMcjwN
         arjBop7oPwPZPdP3Pad8o78mXZl/OaO4ZGGMpKZMRQKU+Cax/FG8EJ0ZT1RsnwoMIzqL
         B/Arfv+wsAuyfgKYfXKnxRYGrtwDQzqznSMXB883bdViiUhc5TLO6bhITmDl6HTJ+aAz
         E/G7WbrB7xF+RYS8zoSQqj/9I6KX6BfuiDeBn7yuXOjVXHCszHVAkNCHaRGhQbwRQwVG
         0kN/4xL65qVpeCbJ3vbKFFwO8x7/TUeQwzQFm78fav3LQSbIPEYqhxTfM86tqjKtYHZm
         O7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003464; x=1797608264;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=XNPcFqpg3EvRWTRjyRkbfpkms4QQic3YDLiO0spFc1X+8SFYXHsexltW0kQOsCK0nx
         y585cMLjnJiIgnr9d5Q8UCw5TlkkF1YjqzzoSBf+0ZEKq66q/7usP4AjYNIGJ7VED7/s
         ZlajV1vE4UgvtI9eL6NZ/V1QoUoNeKQDZhJyrp7nCw1MdsmnNbxO61hSO921fkMln307
         OtwGvo3ZhVEeZVa4jJThZoGJIZHrm8kCNk2Y2y/WWTyE2DbavwBk7mUYtXsSeVBfKuBl
         VvOydIG+usjTZcN15T31c9vYc3Poh5nCAMJuLecf72qyP3JTyFemuU5RGyJyoFtm53I9
         R+pA==
X-Forwarded-Encrypted: i=1; AL+hErE+MB+4ziTegZjVz1ffOl9RykFjG5VyMVQH2/bMg2/KOrPhrus/3+D01f8ByHlgili1V3O9ZwplyQ2D@vger.kernel.org
X-Gm-Message-State: APuU4Z93KQ2tAOsyTiWEDNnHjvOQGgZq29LMo/rxcuQBrM7lJxnz/6/c
	8UU7XmjLU0JIMTbCWiuNmxP4pfKsn8/1InhVtIS+GE0+vs23wrJoWxvsfIx2GxZHyc3ncIxPPZD
	TubO0W6+1ZwmqGEQ3D+qnF8mQvHkMRzK8cSMV0PvZ1ToWPR5Sql0y0/7muXn7foHe
X-Gm-Gg: AZFdTZciKgENvDUtF8n6FIV2tFtpoo1Cz1lI6zU3UFeglRXTwMYbuYzF8+OVD6g/rBc
	grKBSBOOgPVnmwmHUzkJiJgPUjP9eopJLC6yiFfAYxVh/KHbkUJ+HaqSadQkbNvsEobYXAtNrxk
	Rf3DR6q0l3JsFVutshdLMRrz+nVaP3DAo2ex9Nr6w7hHSMFCHZkUEZv9M09YGvEY4au2AXVLd30
	s5zed7kpVicAy1o0pC/q+y3DSJm7fkaNrqhDaGyyzzYrka44GxdqLPxQj87ER1XhkS/hM//uB8R
	6yQY9aoC9uhrK6fxIComuiccxwzYFdXAyvx6hHEUeYonArO91q9mSEBv5yBcSrztYlAt/xmKWFX
	zjov61DkypSnFPfF90yfJfkzVcDHmlXI4LyGRVhyfJnflRiWdtI4lfDD+CTzEGGCpN287aTsWzx
	B20lUk26TZzTWkOsLj7jLamtcqXSqh26Y5pBsQgmkJYhzAGMxMBiQ/3Pr9jp54tsEywKULL4wbX
	qUtqxJMGXQt1yINHG1zcKBqff5fg8PXZSy056M=
X-Received: by 2002:ac8:5d07:0:b0:55d:3721:873c with SMTP id d75a77b69052e-55e990a6349mr57862231cf.34.1797003463593;
        Fri, 11 Dec 2026 07:37:43 -0800 (PST)
X-Received: by 2002:ac8:5d07:0:b0:55d:3721:873c with SMTP id d75a77b69052e-55e990a6349mr57861631cf.34.1797003463081;
        Fri, 11 Dec 2026 07:37:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d06564c1sm95410366b.3.2026.12.11.07.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:37:42 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:37 +0100
Subject: [PATCH v17 1/2] block: partitions: of: Attach partition fwnode to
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
Message-Id: <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
In-Reply-To: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX9hWRmgopf/Al
 sMbA58FTn5nEmqZ0zlLrXn6TcNRAeahKDQqLwQIfMjMCC1jHfZZYP+djcej9gv6mq8tT3yt+x52
 gmH0Q8/QPBHQnT8epkQwu6FetAfcqTk=
X-Proofpoint-GUID: 0Zcnw_Yyuo2Ut_mda3iYN5fRwLEg7HKF
X-Proofpoint-ORIG-GUID: 0Zcnw_Yyuo2Ut_mda3iYN5fRwLEg7HKF
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c18c8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfXzZmmIXG6WD7N
 zKYuC8bCfYmULcc5r9LbXIJClys/LZ5yVyQuZ1qUACt+SCif1KIYPHIlPQ+rHNdUxxB/AL+Q+Hc
 vOVTsqeJDkkFeGSbYMBd5E/kjoRmHs6HwSO3URE16lX14vhxoGTNnqJK8fb8oFmyqcoxO1KaoNz
 SRzYgw8ki9R96WzW+ZWlSBfNNi4KQiXxCeizxB1tfVX60tDtDm/A2/zBwgoag95IyhdRERqNRhQ
 E16DyuJaR6lngXFtYLAmRRcFEC1oDZ59H+j4xqtCvVZNqkNR+fPJfDaldT06xRQR+FRNA4ppTPn
 FOgtjNYkJY6aJdMJSn8Ae4G6HVUivZZGRYVRaT2JqR0Hi5Wm5ETG4qOuf+0gVeuozJHP1Ur9Ikl
 1dkp6JGORl/dM4VFBLKpbrlfK+AwynUKMIOjmZHhFc5pouIV04wRvTCX0SoWwm08wqL3cVRvpTr
 TGWVdmZAt72+ReX6jeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device, mirroring the whole-disk case. Only the
device tree node is attached, not the firmware node: no driver ever binds
to a partition, so it must not claim the node, which a device that does
bind one may need, such as an NVMEM layout described by that node.

This lets consumers describe per-partition properties in the device tree
(for example an NVMEM layout on a partition node) and look them up
through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL of_node.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 22 +++++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..d609c424331b7857ca222fb06e68fc1a71bf47cf 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,8 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/of.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +112,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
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
@@ -139,6 +150,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +259,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	of_node_put(dev->of_node);
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +307,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	/* attach the device tree node only, leave the firmware node unclaimed */
+	pdev->of_node = of_node_get(to_of_node(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +465,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +580,7 @@ static bool blk_add_partition(struct gendisk *disk,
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

