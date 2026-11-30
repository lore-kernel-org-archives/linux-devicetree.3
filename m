Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050090;
	b=g8hO9OPtSZaGYoM7KX1rw3zYaCEEYkPU71/LyfKkUFip3d4MQG7h0H7jPJ0a92Sgk615
	 3ZGUmGqFN3B6hp+LiQ7KObgsgkJ8k5tgGi+CWoS8R6OB6ltOfkWn2VgqymKAEx/ZqicjP
	 CiQAtPu+PCjAJCDTcdF0NZ8jXJVUJBsDp5PxxI5MWixABdQoWqk5+ATb9QTuRDKef/JV1
	 JPDDzaIOTqLoc8VlMeM4rVUrjKZZO7fGLtJJ4HxzT7z/jPnXB2v2Qel0FWjtDJY2RK9z2
	 w8At/iBzv4CLKTlYSC/3PyU7mnIIe4XgGDlp+v822QqfES+wphiQefk4F7BSML65/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
	b=Tmxckd3rSy5WMgbff4rNh361CsPy+1ZUur7XLh/nGrXA1nLbR1lkLESKmpoK27/Js3Pf
	 mK/rE1AvffDXJ705EQ9W9s/O/iKgzzBwL5A1sJV0YbGKOUL2gD/kpW5Iq0PpCHYfxynq1
	 xS4+0UJDmZhhLrvzWKwUDeI7fAYMP+eJnXSxUzPcy0u1DKm2ig5EasF46X5XVWxL08L3M
	 Xs9PDQ1IeGtyE7GDF1a+LpIDs9TbB7dpAXweNleaI0FBAqHSyPOpCzfnVKM3aaM2sRH3b
	 iqinu8TVt27v4YDqzc1IO9E1Emdz50xm+MJRktMFR8Q3wFsUIo8O8FtR++x6p2Oadwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aDQ/HbOs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1E1606A68F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1E1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDQ/HbOs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD85WI1841544
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=; b=K0TD0OFSZIPzL0RQ
	CiSbRjAl3XuQiA75fWYNwtrDXJVt7Z9FKhViDtcs+q1GRws4Tz71vgcIERtZ6lp5
	b4taORMk5hRtloe+1f8Pe/NKIL/9OZ+mMVRi8MmKRRf60SS+b3d/eifj+cdfnT1Y
	gIK6I5T/BXeb2MceCOgL1DR+kLEwrA7XU8lio/jc79IM/myMUZu0EGtTk9BIpUfD
	XnyfNgpLkZEZrFar+mPEu4tuV+wvBjgHwZlKDErsxPchC1j7SMKwT8cfs5EbIY4x
	XxT937EBDyWJf+JL0XKrC4s9pgP+idwD9cShoVU1jI4iw8dvg3CxJuCPDflOk3rP
	1Fo6Qg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b155f4eb8eso135256257b3.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050088; x=1796654888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=aDQ/HbOsDB22CPOCR0RnM8bZxljBCJxp/qn9hP904ksZV0DEZDgIY4YtwS0tjks051
         Z5TbbkQvUM2H8idc03M/X/XAqjsfHUsbGRyseBX5P6DadLofP8bI12dfadofOtCFMFgX
         hM3yRM2o78vO342ANQa/7hhMGAssq19vH7oneAbQN4HBKGn1jkOb4CPWUJ9aMNqIE3sj
         sBRZKSTOi2J3JqWMh3k4BuPXZVer8HNZEeNJJWhfYrPwp62nG9SrVgbrtiskO9+kOIQC
         9dmxJ26KOpO84Iwon+w/saXngJADtOOc43nOiZcZvZ5v/tXgiilcv/07A4MApHPinFa6
         mCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050088; x=1796654888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=EjNnnSx4beTfwW46rmqzQ4L/r+lVjnas+bNL7IGlagH8mbq+bxP3EGj9mjbrLp8B4e
         7lqqjfzMMo43aQ/ahShVlFGhuffL6lh0YvfKblKQWceY11QTohxWj1fzrfCm1yaPG39f
         JekqJZqq/A+ATJqrQ0u6ZXY+pg9lNBPaLHprsb0BP9X8lqiVq4G7zb2KE3aAYjPWWcJK
         zMAeP/5CHrq7i6pdZ2lHtpQvw8zB/KFFYuQ/mwaU07y3WJ2UwVPcKIHSOY9d6s3NqApe
         mO5dhPfPId07ICs13uE4uuMymE16J2ypLATsfWWoF4/Hch4VvEiLgXWnSyUqcL5dKF4E
         twxA==
X-Forwarded-Encrypted: i=1; AL+hErFRzzORQ9kt0SCseXc/DZIZlq4zjTypEcdqUnr6RWNvEgQAmJOR5neGe+hC+i/7ZFNt6/u6NmflWSJR@vger.kernel.org
X-Gm-Message-State: APuU4Z9bK6AERwKfL14wGBKbIknb4dn9YpWsfkt20iR0iuaUJpDzzra3
	HO1+9qoLVnWwNBArH5qI/aUWpKyOmohvT4lfPTOjzqaI2th0VeD4tMjCtwYQd6IgDgGhGQYJv3B
	kWSPSn/uE0/tE0dKtT5E56yrM3ySOFu9oXwET9vCRjzweewFrNLSpZOChrZUfrfbx
X-Gm-Gg: AZFdTZeUZO8JOJCf4RtUSKzd4+DNP1kgVDxHJhfuiVwzG+YbhVkKpdWqFCR6ZRkCsv6
	Zm2CZ7FomRm8PhUzBdMogZ2qlCfTcJiO79NtwX9/RZO4RqQFzXPbdKMaPXlyroI9tdai+EvhseG
	4qYaSpcUsHOSTY4+aU7z0pbZjCkvEdRXyaOydUCBL6Ps251xhtrrq0gUYlegmR6MlcdaMufZIgq
	ygr4f7Y3IedMItQyJbmXjNnWhe2mCScGdfA63uzLKGNSt4r9cRH31eosXq3jo5qMz04DheROtFu
	csJLg7BSXjfCOtY7RO8fyGnYpJzr1xh33CJWX+auX91TEFe12NAjdMYEAip3oYyJslG/JAYrzP0
	CcbKKY3m1eTKPeS8r4gebhmZAZE+HTZeJfnYDhgu10JT6gBoluVD8xbVq3c/NpnaPdOfn2leGj8
	bhkzQNDbib/RczN+HsN/FKhIKm5ZmK7/k7f0YlD5klK462bD/e6mZ9uQm1DJSLbHU=
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364767b3.54.1796050088429;
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364507b3.54.1796050087973;
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:54 +0100
Subject: [PATCH v5 05/10] of: property: implement the .property_get_names()
 fwnode operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-5-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2356;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ibw5HEOCbadsSXgAKtwPHfm2q7CZNZDKyndC4A+/hUE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybzNnr4q8ioWZu7ynS0eaRe3IWpaQFBagy7
 Phe3L/ICimJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w1n3EACmwryXX69eo/nDUiXkj/18xo1s0EBSo4vEIZXNuMIxhjI4UumKkf9aeVY9Td8aur3QSev
 /QNNo7iQ9iazAQeFbyCe8+G+SU8hzI3EqKUhEceb8vbpoTm1ALH3hRq93xTs9ukG1+TPBhRiMfl
 W+hpI5rXkddmx6JBK2Vo7qGOnuaO2riTN3Un1RbaO8+VMgsPQkcH4iiBIVs0r3VPxIPkNU3xwif
 3reXLNBWbCHPOfdWg6NPwVUra5/D+1fVGFpPtEpRxClBr03oGcaUzGTaFM4mdgrPEeV7SGjvBGB
 wuaoGZmcW3O6PJs8Ro34pKYxs2NVe2JCDxONTOaXqCOWJcljrbi6OJoBA8JVeyFdSFrQXwOnzUO
 Qnw4vlBkzE3bFofJL/I3WQ+SNxwrJf7VnMxhMdAg4XOb/AmA2fxfKtZja+mgZZGvWusNbJXs10z
 Uw4OYBy+/dlIecCEulNCQFmXh5lan3kRnQ3tW1r4zYBPUYU04ZtDjYYc2LdEzpslOM5zJLCtuTN
 KXxepnawrkadja8X9sTVXPtLyL3RYkiUC2wukCAtJQiej7800Ie5JFMGxpx7HBc3EIxrhArESNJ
 pJpOIVhsYx1TV0nSb/ojCc4KClrNI/Pdy4O2E/rhIIqRpIoA9jRUlnbwVaNC0jMV0XrxLPJPkUt
 cmdu8niZujtcTbw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: i7MHx6z5o6Rq7ahf2K_o0YiYgBkhgvDN
X-Proofpoint-GUID: i7MHx6z5o6Rq7ahf2K_o0YiYgBkhgvDN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0BdJ18zZgHLR
 PxKJt63TpyvBd2Ah/9QjuXkrt18OIaJs3XxmD7dzbDgUM1qzqygrUjYIwS5HFciWiQnXI+5ovmA
 zNQQ/taaGYkqc9cOddSyYkzvJRJ+PDkISEih/72WJ6D49PJ9enTsaopEEAL6jfjG0ANMc9hJ9Ic
 V+emBohVdrDVyw520PuiafSXJ4GeP7uZRqPg99LDYlQP//g0Rzi0adhEjKFOSlV6Wx157WYdiHq
 ipe4xQGQJi+RmXw9AJd8rFzOhGIgh/Jg+VTVCyxAID9zFfMNxuKKJCK8issWgoCmmOD+UppzJPv
 QGLTNuEwr9cKkF+RDAAyDm3IQYZEkXZBQOiD5HdFr/3o5PLL/AiDINRIW5ZyC7pTFhOTrI6RHyL
 IVBf/CzZ7Yx+ad/EOchgXA5iqbFu6iMwrnrzkCqpYoChfxBKj2u9Vn5t5WjS/bLoBMuecmidZEq
 6e2vrYPiYzN/0rr09RQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0zSMSuWXFHP+
 8EdhsQm56vUhqKL/L6vRYGNQG4gBIoGt2Z5KMNvRSJAxpJzs+CjcFdnMJpVK3c8zEvI+27Cs76I
 4KHHBuOu3pf41XNpCQip/P1TVxZ02rc=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8ca9 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8UjnoXlOBITzfPZmpVgA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Implement the property_get_names() callback from the fwnode interface
for OF nodes.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e8bb8c7066ce6223dee8a85e027f6..f8f78b26a4fff30be9a76537161b7ca3792b37c8 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -21,13 +21,14 @@
 
 #define pr_fmt(fmt)	"OF: " fmt
 
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_device.h>
 #include <linux/of_graph.h>
 #include <linux/of_irq.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 #include <linux/moduleparam.h>
 
 #include "of_private.h"
@@ -1120,6 +1121,39 @@ of_fwnode_property_read_string_array(const struct fwnode_handle *fwnode,
 		of_property_count_strings(node, propname);
 }
 
+static int of_fwnode_property_get_names(const struct fwnode_handle *fwnode,
+					char ***props)
+{
+	const struct device_node *node = to_of_node(fwnode);
+	struct property *prop;
+	int count = 0, i = 0;
+	char **names;
+
+	guard(mutex)(&of_mutex);
+
+	for_each_property_of_node(node, prop)
+		count++;
+
+	if (count == 0)
+		return 0;
+
+	names = kcalloc(count, sizeof(*names), GFP_KERNEL);
+	if (!names)
+		return -ENOMEM;
+
+	for_each_property_of_node(node, prop) {
+		names[i] = kstrdup(prop->name, GFP_KERNEL);
+		if (!names[i]) {
+			kfree_strarray(names, i);
+			return -ENOMEM;
+		}
+		i++;
+	}
+
+	*props = names;
+	return count;
+}
+
 static const char *of_fwnode_get_name(const struct fwnode_handle *fwnode)
 {
 	return kbasename(to_of_node(fwnode)->full_name);
@@ -1737,6 +1771,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.property_read_bool = of_fwnode_property_read_bool,
 	.property_read_int_array = of_fwnode_property_read_int_array,
 	.property_read_string_array = of_fwnode_property_read_string_array,
+	.property_get_names = of_fwnode_property_get_names,
 	.get_name = of_fwnode_get_name,
 	.get_name_prefix = of_fwnode_get_name_prefix,
 	.get_parent = of_fwnode_get_parent,

-- 
2.47.3

