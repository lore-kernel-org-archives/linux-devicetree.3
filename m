Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050097;
	b=mxp+ynCXX33Iy9IjvVEXDkicSBW4Vem1qOTmroJEj+4su3fIr9bGn3oaQ5EmfSQglWDE
	 rfxWWiOrAJ5l1x7pxOaHiqGfv78DEPOOhWTNJi/bUqVnDoieqe9lbFE0B+6QQLHVeWxYt
	 YTONZM92vWwaH5/kC0iraVtF4MPsUg5OwWvQMk+YmgFgZWMUymTJ2cSD1mqYROWk+EN3g
	 if2cHJ5CQsoKFqkEjf/0QbSy4YQYC2w5IBirfwT/FuxWeVR/eIyw/C0Zjdqj22PR3JVux
	 B+3AKoXcPgG+iydVBd+ZGyIcGEE130XJO56UOAXWm0hNZHmgzw1oB3xN/CkUEoAQtRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
	b=SYD+eKOy0TO0qUXrgSGRYFD4ybu4sJ5nF2thkbNKYp7iU3nFwcjtTFLdyqIvoSkVQylx
	 3750cPkWEEwwr36wM/RdA6XNCz23N+VCR44k7UTZmmxLr0YtO1J9LemUsImZ+06eg+YXx
	 0Pw7WwPJeTzsDt3Q/qJEAbNn7MUZGTuak9gFyIQ7EBbi088QL9TntY101QWCimLhpYr9H
	 ln5bx68iJNF8f6tv0xCircwTdENVgWoeIlWkbI2gK9FEdQWxR2Hz58xz2ytbp5kiMFc1g
	 b2bn/nXVXR3mxav2xMY7NNiNqAWM8eQjGimB9XfuZItmde+lvXTddEsEg4kcKceSAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D143606A6BA
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D143606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD85593097057
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=; b=aD2sv2Ga4qym0sn0
	pnUMEGHlmGZuvasEgTIGPIFbXmq84bNyjVf2bamglAwMIpp4pf2rw8NuYrGaAIQU
	6LSKvRgVchNYnGOA1LItHjNrBUON3KbGajo7uOyg+n96ipSKI0CJPqrFX0JIqyRL
	RYueAIl8jPZsGzpJe0n0yLojzSHsQMmh4fGNLWnjgAiI1O1igCtz9y0m5bF/s1z4
	BHwXjVVqvqA97OsblOKiEU4ttF7zYDstJLThuekfgheybizzSlUGJ7Gteb7Ceusd
	Dlj/9AWFdPvEnGXCsf0eYuSl7LH+sqPkwyVyOm9n/oReU45n05AO8FB01dXRFhKi
	L58OKg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b37869f851so157489807b3.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050095; x=1796654895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=kG22P2HEjo1EdPjbkMGjl8peLu0V+jfSJs2AdKV5o2oIrgiO8Il5vsDIf7abb+Jl0p
         J2NH2hWONZ8D+svwEntsUdr7mp0qBZMPuMCV8anOAJiGXehXqLzMXqqWoze8MRa/UcMt
         rdcnfJPOjcau7qyVsnfPs1kOSFFg8uX4AP+TqxOo4KL5b4F1I8siCK/mUoffbptXcoI3
         evWz+mWhSalcGPPT4cDgVwPp+NrAO5ZNxUakXsYfsiGs9WLx5o4huzSb8V65Ad0xaR1d
         bgvV0Pe+QvUQC4dKEjMNYUIQVoHf9PfnJCST0NSSHmou4m7NJbw3ynMj0PYJBHBW94vS
         Olkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050095; x=1796654895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=xz8jEkS6QRfPA+ppFBn70nE6J6+gOszbgPCBJvqnmXbJ+MQIg31UaqGcwskowNKWt0
         DNDCRsq6fHGBZxMYb0cEYE97ls7VY8SqzdP9vLWJMK75vCXGQYHoKP9W+kLY7G7aInIs
         tYqjGljAKkRcw1ZVt3EJC4LnYtIomoiI7J2afBEGiKcmZ49qNcP2CnLZSJYmWEzIYixJ
         LTSyj2CxXkvOlmTsz6e2rEVklv0dsn74TYTw+ctkSX0yCZVdULHT+UgSNUXEpyC32dNn
         mVAE9iuhlVj/zm+ol83WgVDVGdV8N6Um2pVUttouez9RRSgXKh4Ksndh2pTs8QZ44Dic
         DCYQ==
X-Forwarded-Encrypted: i=1; AL+hErHPo1DJas3theihcVRxueO6zJBQGolUEPERj2LK6q+huHNiK8nGUMvqEhtMuf7VktOCeUc/ieGUYJTM@vger.kernel.org
X-Gm-Message-State: APuU4Z+VSrWFYrXDlTN4CGPjY8XKCx8VV6+ncLboORelCowMRTt+m+Y3
	UTjGuW218FUranQ6v/r85i5QCalqJvl7tmOWdb5LoMxcKlF7mYobDgBg5AN9t5duA22ebDknEB5
	mjiepDIH48XmsNlvTv5AsP46ZEGr6IVFRa+w1SUblqbQop/Jccnw/fhAECAgqqP2N
X-Gm-Gg: AZFdTZd2sW7Cs8oytk481MybJFkIagHVlOjoxdNpTUv8H+mFMKR2AxfkEYcIN62QNSk
	xMRFUfhj/7S4qjQX0shfWP9S6ajg8HFVAl3TO0m5sgVrL4w4D96PkfVA68uxhntUgAyZlMW1Tgj
	ldI6KpjpAMzWML1D71GXULJfJMWc1ez92ufbg+Um+WXLy8sjud9cLnPO+xKvFx4F06++iEaZRLo
	oF1QwHFLWuBhCgLNngFBwESNnOSZeKc6qBQAB5GX91g8t0J8Usjh3IkMdU1C9JLkro7B8AtxGFw
	u5X4uqaGr7ZnmX8y18VSvlytapACp+XKh+0jzpvb9PXe6MnKJXo9q/lkempmO4EdGQYBEWKb52/
	L8TFOF624J6EM7x6hY4gTzW3zmwsNRx/37jpRg4pFUL8uvUVpixZQebOAyu9SoXDl3Dzv8yxdbL
	WEf0tEM6EVcMg8S376XkCQeJfb6LxDSjut+ZhtdxgJeDp4dRpZKlLyRJQbbsLJrG4=
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225467b3.32.1796050094690;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225167b3.32.1796050094102;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:57 +0100
Subject: [PATCH v5 08/10] of: property: implement the count_references()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-8-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QGBZOXATPzvogQv8bRz5+cU8OtQXrKU5O2GztNywlBY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybC7QPgCL4ypZjcru2Zp1HicWYAymxhQVlo
 ryMdO3Zc+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+GvEACmqBibZJ4wWzbGz4YmShn6SyD7sGuC7vXXA3w9rAxmmp4ljgRQFzOLF/405YRmhGhNg2U
 P1GImMeUZBaG4ZjHHR+IQhrRNQhtVuKKTuOEeUpvRPGUsChs641MXXhaTuwAIAgL5uKZPln266C
 WdI6djmlaHsrQCjtgLCClhmTCu3ZYm82GORKZ1i4YCdlOFlTNdbCMM2nVy7ZSlGbBZz1OBAi8gC
 coVjIQ3F0sG0f/CMVWstB5oxbRdCQGFCIWdzxKhcHxucAuuV6Eit9DCRtUZzNm/oOHSq1wnYc2M
 BiA17tlOfnYAUCkFCM5mBr2FhoPKVo5gsyKDTNfD+9bFl/6hAthnTHF6fUtv3LDyrLWyWNITfgi
 fNAvYqK03+DDvw+WJlNPkW23d/LSp/kYpENIHeFAPDsaI6FOzK8sJLOcAB1epyqFxdb2iiJswB5
 SJWXQps9GDlFAGUXPXKWcCqEc4eniWjXexUYRoLOAZnORvdT5k13cmQaxIMbnUWX2nDXair7XKr
 OXP3QvdcJc4hvtdhApHKy4W/+2w+3TCVO4wX4HrvyidABV8KyiG1NBFCFYxi/7jy4lUTKjXp8+z
 UM4yARaEKpWM2AF7U2y+uxbOPwPfwkvQhtepNaXdBAAX0NsrbGg0GpsTdXx39zzE3Mk8+Br/JSQ
 lSoaP9z1X8a6aEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5OoemdZoDzRE
 6XZ9WIsNF7mbYNaL+2f4hLMkP5Atb1J2Daz5Cqu0frI2hWwNtDUCbyJuUnvEBqiFr+aPu0CWSwf
 JUoztAfvD/5piCWQlqxLj7vAnRBeVPc=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8caf cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zSBz9IY8uK3Zdpgw7pcA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXzytqEByiv53o
 dCVHbCKiRvo2Af+I1/ESPmEIPd0sGSyWScxEpNsMWHLyiUSSc7oMuaOXxA54VCJU6iZU6EXRD0P
 1+br5iPKiOlVS4sVB/P7i8G2gBaN0s3ECpBzvhv6lgkYyhXzREGnNkokRvXTEk/ZyYjt2++NzAl
 o3NM2j635H54VW2tM4e7oZ2ky9XUxyfUuhhXdMyOZBUA+uJtXHvXaoJ8RzFBSEotx6dEssA3dc1
 XVPxsMhy6/zpmFpZ9QGCvCFj6Nr2acJOK3VsYKLG4MwF6spcu4FknNBbrQmCwyNO4tMXMDtlD55
 Oh41IZ21W6KQFGcbgYFtjSn2xRR3KAsxAveCEQvKll0HqYsoVhDX3+sn12NqvkbGHPpCPIcp1m0
 5x5nFQlKKt3XpkBwab4ye/m9lNoyaw8d4WqApd7z6VaneHEtZKyO8VBUwE5oHaOBtav9+Ugq4Yd
 85RRREldQH8WCSnSHgw==
X-Proofpoint-GUID: -TZLUGRS-Fl_6FTbdNkGVwjBjzzCWIua
X-Proofpoint-ORIG-GUID: -TZLUGRS-Fl_6FTbdNkGVwjBjzzCWIua
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Implement the property_count_references() fwnode operation for OF nodes
by wrapping the existing of_count_phandle_with_args().

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index f8f78b26a4fff30be9a76537161b7ca3792b37c8..2ac978fa92d19c6768c6cfc846122af4d80b685a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1236,6 +1236,12 @@ of_fwnode_get_reference_args(const struct fwnode_handle *fwnode,
 	return 0;
 }
 
+static int of_fwnode_count_references(const struct fwnode_handle *fwnode,
+				      const char *prop, const char *nargs_prop)
+{
+	return of_count_phandle_with_args(to_of_node(fwnode), prop, nargs_prop);
+}
+
 static struct fwnode_handle *
 of_fwnode_graph_get_next_endpoint(const struct fwnode_handle *fwnode,
 				  struct fwnode_handle *prev)
@@ -1777,6 +1783,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.get_parent = of_fwnode_get_parent,
 	.get_next_child_node = of_fwnode_get_next_child_node,
 	.get_named_child_node = of_fwnode_get_named_child_node,
+	.count_references = of_fwnode_count_references,
 	.get_reference_args = of_fwnode_get_reference_args,
 	.graph_get_next_endpoint = of_fwnode_graph_get_next_endpoint,
 	.graph_get_remote_endpoint = of_fwnode_graph_get_remote_endpoint,

-- 
2.47.3

