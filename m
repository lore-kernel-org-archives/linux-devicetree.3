Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050086;
	b=v7IxHZde5nysmw5xfce9fAssxMOJsBcvCYQrBpStFsjxf++TPPwaid3lz/QmYveUrUNf
	 P5B4Qum9VHtusQY+xZqxnCI3EI0og205hrh9gJwHpT0/tLz7V9f3e7VfITvGq9wdB7yZI
	 /guF2zUQ5mCNiRytNb809/+Y1C10nVAy7tmsqn/M4C1zrlQByr7bgeTzvSWNnuuRuFNQx
	 08ODUmvDjV1TRM/ZihZFwZ3Rj6FufsAqsLEBTzK1yuxaIFVK4yitP0MM5vumb7d0olfBA
	 DKoaUJJUw+88StgEFWlt8IEbP6SersovEvertTqQtq6ZrV5zwaOwHc3hVzJb9ivbrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
	b=LBOkOidOAYJeK+aPfs1HA+kz6YTsUwoh52XViNfpmuuKn+c0rPCqc2s2rk7sCw9uKd6N
	 Ow+yskhaEktrdjnGtVManJW1URs7HsB0kjUn4S8MRM/OZtVGcmb61EGzMYPotT+u5qG/x
	 2m0SttN/03cnPO95XZElG1Bgvz/qfBJXRt4yc7JbXf9/2BWE9fAJ90KH6p+WQkj5YKqW2
	 3BKbseJoTQn+y/EN8Xd/waboVSqkbeMmkVoYCnJD5k6utrOA5d8IBaO8p47FzAo55L13z
	 LIVhfjyeTwSolLJ708DzZUFrE5h3muMm4iAUExSvz7E7TCyUrgHdRWWwNjxcV9M4u1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cL/Y4MMA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DD6606A33B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DD6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cL/Y4MMA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CAT1056835
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=; b=WUK5P5y3RR+hjCfb
	4vxMjJx54gw9PjvWh1yNPZYzs+0D6n4FmdVxIpXSOPHT1zhhXtE8QEgm/ZENAAKa
	+euoYrB0PMyWPtvAlB83Xv3DNiPKCpxw2gDrYe6+DKys3qAqGiWZ7CR/xVSpxUcV
	+w8vgVRtPbT7UsgOxLITyloefapM/DF8cl+ZkjRzLmkOcR+kcGmVweWapP7YpfLP
	GNCtck8+jN4aGfsRRNqHJ07+4g1p2GCj1LshjzgUep8+jai7vrpoJci2q2jONJWO
	wf+UwwbzqIOD337NmY9/SI+MKVlWwkvda6dqSOhmZJXy1S3m9NqBv1TVhYjlEvxM
	TP2fag==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhs9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:05 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b51464f007so127177137b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050085; x=1796654885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=cL/Y4MMAYBOJ5cREmLunBHN7Xh2eu/NgP70P66Vzi6metmZVXKSicRi7NhOC7GqH9J
         WDmz3k4MMhCP5C/vlYz6TLFTqyuO8dnsHOrywc4Al42dQAOgRh2g3R9TmkV9MImJZkm3
         F5JNZAbDrydP4y4ZwLg2gJF9y8f/VittTI2Tpkrw36jmJacECobuTla8p8Z1Jxy3vqsY
         oWskMYTH4HzOSkBmat5lQVIKrQDMwVyO8Fyashn9PPwGx1Xjfx/J8Si6brSfdkv662a3
         xILrvB/587pkmnIHq9z3U24nvMbbod4LCJJslK5pZFv/dl9Lccmgrzlpt0aHYpBwisnR
         tRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050085; x=1796654885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=Yn8Z0UyAuNKCl/hw5hIre1lmnI2QHMjNKMuDCHh2W+JNQo5EvoDiSX0++R/ZKVI+Yw
         V4BPKKHouTmpCp1E7i9W8zhRCA2cuO2NLuYSKpDKHkXlzmMjcWe/skzkvKNM333Vd/bm
         8ExIwLlD5cgeiy5zAVxOsCqAozfZW3OTO7IGrJAc6expNSakUlHTely50HCSOgdVmsNK
         9X0l+JoXmpGpOOzNL0QHw8rMbVT3IxQe9aE3AbgthNEGQGwjxmEEi9ok849Yy384Yf4A
         Kyd/jxn9ywNXZ5Zvmc8ZkrJmwptpzkaR5Qkk7eogRMQif4nbOd7tUBUkGAz61C6BCVcT
         Jw2w==
X-Forwarded-Encrypted: i=1; AL+hErFZ+1sYzY687uVfyyn6A1yS3kl0lO7inY1vsv/rw6SSiXlBkWkGZ+Q8U/7GbmVmMDQgcXd8rPANug5V@vger.kernel.org
X-Gm-Message-State: APuU4Z/xbgk7jBDYPHn625WCh3cwpI1ouf5XlEFC0685l5IEYXaZRpV8
	n3SeNCmPSjx5aTCradyG29fu4sxa9VFKP2VEVGV4akQHcbheBggsQ2m0TmuSr/d3uPuj89sZOZr
	wz8mtK8EJDelwIsKWtdAyRxvL8LlFZhfOPI7I1HJQEImgcmP45ZY6Y6J54qboVhlO
X-Gm-Gg: AZFdTZeRc8wk3i13kvgjiDJp/g4Yl9Cvvqvk6AldCdFg0SGqndBGd5+Sp0IzdB9szOQ
	9BZadG+bJsNgeOjlDBkVSZPaPBKf73ZkHsPh4OO2TDVkNCcqQLRtR4Nk2+Pb40OLlXXyX5Ddw6y
	xAb7u2mGI/gI+7Aab8bVQSu+GaOTzLuAtXdI74sStUaiyNiNAqdPoBd/QZcsDH8UXpocDzBLOT1
	lorxRW7w30mC5jPyGmzqj/CTV1fWiz1r94f4z1el4ahvL90JFwjHJXprRGcmPun5S7m3knL/vEl
	doXhfBxQQRzrJPWjF+4kT2URUQXdeBI7a7x6axHCONpD6CIX2nRHOqjjdwGiZHm4ZinfBM2VElh
	oUg7q2ZObLMY/oxkj8cZUHuxpAGTn1x31zJiHU6FfKIQgW0GeyAt8zTPYIXlyiplB6ms1SFMmDN
	Z3+f7Pp0Km20JEbjZkWEzBPtM9DTn40ZJtaOz+rUENWUZsivlLz/s3tuU+FxSYfok=
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408657b3.19.1796050084756;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408427b3.19.1796050084335;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:52 +0100
Subject: [PATCH v5 03/10] fwnode: define the property_get_names() operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-3-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1855;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlyXEW90tuaHwDARKd4JGB2+R0K81QD4UYSlZBasTXQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybmt24zafbfGBA9cyRmsI/g1eVnCV6d41N6
 Yqd3flNpIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w7OzEACbIoDIsBnEiu+KdJj4FEQyvJjau9b/BnkR/kSJSvTun8enPoADQuYVEeZPlmjQVTQoiog
 H53hujtn/6nrfPcvj1hVJSIhlHOU2pnEp0Tp/wwaS+ZHVMrDaXQ4k57oMwzlhf1MV9ROMjIukjG
 ZdD2+xV8A88edlKjo+acTAXIiypYrFkc67HH/0edo4EqARegpdQLOlmOLgoa3mNqvevm+kNDjts
 GMoCDHMGd/XHI4bXUhz99sAqTO9myHp7gb7Kc+iODtxQEkFQpIVO1+db0N6BhPsGAnuZttgvGFD
 ByWtXHnOrWkKPpnzcZRKUlai37UTSnxNgQPSTFh3Ncl+HPq+++pz7c+SMflyZ4JpoXSL1exuh06
 xvVuohtLub+Nx00hJ7uTdlvz1EQhO/xEeAoMA8KexGKsj4lKeSqXu7YFfSYc2kBWdoJrqvsPbHh
 Mq8NMVCcFA8CBr7rVVW3dCD7FLRMwXQNcWquP1j6g4Q5b4hUVOK1bOZmSbiEmFxjhVO1vFaIfYm
 bpKnLYNQHqndMtdqSg0RUp5jLlJRz/6ANI3E+oiTozniSNaZzkeqoTd87wqIBDMo1V4n5cVS2jL
 zHEPOIl4LyZGXc7eoE/5AdEv1jk2VTXtoS2QNaJw2Bl83rgBMy6wt4V1+WG9iYfBOetDJ24VXdu
 w58+LOeFT9XpwVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5XdiNz4i2I1P
 OM+pHUzF5TaW8OGUm7xlbUilQXeVmcagV6G06v8uTg//ONFyZ2fiSLDyKQrFfGvDZ296DWeSmKO
 3ghkBBxKd4cFBTpoVxAiNIRus5VeqopyLaiXOqKT6ZLJbCIPehEfgJhWQ6eKj2C82gpHaydCsOG
 YbrIOyZEOqLR4iC86uI2sYHsIIEGZY1H7RTisc1svu4Hd3Ap/llmMPQcD47I2hUdefBIEDL61A5
 99hUShkS41sbHhvSrBXCLMcMSWSZXzivIsjWvF6IpacSgzt8Eh4pvMqAxWXzN40D4uOeTD5sLLP
 z7/HsOgFGHF0yhUJVhmKglgRls86SsvV/VXhSVcns0vRJsEvR4eNjazZxxCu75armTWb0jE02ch
 bbEIOQH0scjGoTI95O0hVbXy+bOcL1RiGg09+mRvicCmI+f2bNUbkIHBNJ81xFhbj0w0w6qzmoO
 OcA2veM0x6dglbXJafg==
X-Proofpoint-ORIG-GUID: Cgi--_lw-eH4xYW5ofzZfKTtXmghYieG
X-Proofpoint-GUID: Cgi--_lw-eH4xYW5ofzZfKTtXmghYieG
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d8ca5 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=jHVjgif8OWDE08c-SeEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX1jzyiAYMcpxM
 42d5FQWyfZ1Cr9cXDnE21Yq53DMS30XmZpzhs+y0h1QjYg56/SoNECpkuJYiUlWjGR88Tx9SuuH
 30HvtbNRjI71sYmE4i4n7W3SbIpAohM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Define a new fwnode operation allowing to retrieve the list of all
properties of given firmware node in a dynamically allocated array of
strings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index a9dcaf7e70765637a0c33af2ae0ac541e15752ad..2d7e0b9245d445d473c7317bd27058abe5750b40 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -125,6 +125,13 @@ struct fwnode_reference_args {
  *			     success, a negative error code otherwise.
  * @property_read_string_array: Read an array of string properties. Return zero
  *				on success, a negative error code otherwise.
+ * @property_get_names: Retrieve the list of all properties of this firmware
+ *			node. On success: returns the number of properties and
+ *			sets *props to an array of NULL-terminated strings that
+ *			must be freed by the user with kfree_strarray(). If
+ *			there are no properties, 0 is returned and the props
+ *			pointer is not changed. Returns negative error number on
+ *			failure.
  * @get_name: Return the name of an fwnode.
  * @get_name_prefix: Get a prefix for a node (for printing purposes).
  * @get_parent: Return the parent of an fwnode.
@@ -162,6 +169,8 @@ struct fwnode_operations {
 	(*property_read_string_array)(const struct fwnode_handle *fwnode_handle,
 				      const char *propname, const char **val,
 				      size_t nval);
+	int (*property_get_names)(const struct fwnode_handle *fwnode,
+				  char ***props);
 	const char *(*get_name)(const struct fwnode_handle *fwnode);
 	const char *(*get_name_prefix)(const struct fwnode_handle *fwnode);
 	struct fwnode_handle *(*get_parent)(const struct fwnode_handle *fwnode);

-- 
2.47.3

