Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050081;
	b=E3F5AiuXzxikE/bps0pjxzkILDL8DvZrIPRctTkxttYtK8g0NoeKJahmatGIq4HzUwVt
	 VzQdglvk7Fh50pEbJc2pZ5v7864WZ5gJs/WEWs61l6Ww4AwPyjuRqC58J7C6nLGtAg+bf
	 Y5gs+NSli1TrNURrIeb4G5MZoOw/+ewEo4+ZoWF9Ig7Z2EoMHJjlIAcJRzXUrEZV3sc5r
	 9+sZ3tLIAwYywSk5ia9fSEclIwj+sWrtboy3vFvROMSvN0nutfXGPvaClSvBhCvrdqvqj
	 j04xA/UwQqSDkYIQh0WKn8J+PIpUlw1L0yKWzKJAiO2rCH0harFg85/S5yzPLnG1PCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
	b=WqOXcEeXI7hc8SOk51NElIdvgjmbtMvThkNEBIqsDBzkBsJqa+VAHRB3kII9nog+5YFK
	 C0jlaXw0U5KCmxMIjZs4emg5EkvBeDADiKeAuz+BAf5kzs/L9Fz5cSRbzqDXfl/MwsrpM
	 PaQCDQhEh+2xmcvNehPDdcZjBzarBkDFuQSe5km2C0riW941a2y0xt3QH1d6TLAlAc4yI
	 sy66EXv60LN5fvF9JxAWM3b078D5vD9NmGd0kT90/sqXHw9atztnpvSVHXJDxG+VR/RwJ
	 karlwgnmFqJiQTwPAJCmXSVCQ1SLe64eNUO8cyCMN1S0dzfx5fjGpekDlUeOV4lovEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeZZhogv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D0F606A338
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D0F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeZZhogv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86fP1841603
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pSijwnVmUzmTayveq3sX41
	oR/hrbc9y9iPwQvNbCDmM=; b=T5Dw2Ihq49t7tftD2ppmE+IlkoGnVPOkzc+37k
	cTDmEktz3jgEJm/Z0+L5t+JYxVXmYRvHEGASVmqYd2lVL/S3nw7F0DgZ585ymw2q
	5jVHSy3ab61ICT/pSm9Wa1j1leHH6I0y1jLjTJSoTCmnEEKzTWXyDUqpx3LF+BAK
	RUrw1l5PO4wslF1s/B0c3aQRxwuB8Esc8SowTyQFDNqMRWuDaK2SN156X4r5WLpT
	fsv7akjua8ruGmHJ5rG+p8b+rz7k21u9Aiw/ikFe3rqYXfuR3TshUekgqGwGA8fz
	W58+r8z+zyB3HKO3sAW496GyInBSDnROBtM6rOJxl20rU/2w==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3pg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:00 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4b2b422c5so94931157b3.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050079; x=1796654879; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=IeZZhogvGFmY8PD2i1hEB7gg9Q9c33llvILzIb8EvEONbtEN4Kl2rKzyNjFGGtKXIP
         BjseoOy2CWHYNPo1MInsZyUWM/Cse+bR+w4VOWpiJ/SSFuw37UUqZnNzKIAlsS7E3ns2
         6akUvgj0ia/Pjv5coxQ7Abp2YqQtP5WrnUgPh70yipaKI/mX5+JIsbvnQtdE5xdhN424
         n3kcwIuKE8SgM1dd4qDyIV1ERXX5rB0tkuLPxwzt5zSq//oLPw8+B9vH3HCwuzSH2fsM
         DFnZnWCmJK4FXYw6UJLR1Ctp4dfUlE9W3Z55x3uYV1oog9mHZGK2BoAFzOHWYfuwX+rv
         2cFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050079; x=1796654879;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=J3JIkHTQKKD6zq2reXBXKfKr9xrDOCpr6o8lfKmydMVBAI0+LskDYIBWQ2mvYTcLp8
         Xc76lAAOGr2lHVnk29n9EWBhofEoIlAp0F8RWruL41xtepMBv8gzFJ6BqDf3xBDu9QMA
         WOhJEP8AFMpQVpud2qDZEfGvBFs9ljrDtxLxSOtF8DFU+Izc3LdWuL2R3Z9AAdNtpH9r
         zCvhl+HhNPbxdd1Bne+LnbXV0vVl5JLxFdSj5MuWkveko0/O6DraonzQP7NfgnN4e41O
         blAeBQ8hvdoh87lqrT3ulGf48LhaZzUS7SQkjdk9QRvqc8rZvUtiUgXRX25JIG3Ceqzb
         4+GA==
X-Forwarded-Encrypted: i=1; AL+hErE4dhszT98O3IvPKSr/szK3KMEsb56BpJF2Gt5BAGliST6d9PoRefcyhOg95kuYZWa8Bf/FCzouTJak@vger.kernel.org
X-Gm-Message-State: APuU4Z9tusf+5srUvAOT+YbuiCDWjL+7eQ7nwMtIyoCFGzHHtaM0vVIR
	rRDSKCN8QZt5cnjcACyPAfZ0Y+ZkdCp/Nn09XALJCeMYEeJUSdc6kbVrBdW/u77GiRBydkZLiY+
	LhFzW47mdvs+l6C60Ef5BtvbDlUjn0wHb813X7GbiYJvZBNJl5T2WJIDtU20ehTTk
X-Gm-Gg: AZFdTZcvTQMSN+a6Jba4jp2QHdfEYcOFxbWdFbK6T5dd7uEKGvOxA1dqERZz61RqImL
	2qFY69vgLOAi3jdgH/X5ot8rV7RNGiJmzdZayl4TMyXJ0JFDDqgCq67ZsineMhiXp7Uy/F2hB5k
	y5UZyk6xF8WQNsFKWwbiU5N0w3Gt9XW06LgIIea+I/Mmi6HXQChu+bPZq69fA1Lnh4A+qFEorvr
	w3KnJkPiu6ec9ZToYBzVkR9xzIP5MgUbaVj5EgZTF130/klPPJ9hMIk67XtONbNe1BWFc1E0s1x
	OcZozUbakruEnDU5pBj/P1Nj+tmlyicIdqf23goilrZQKJS/e0j2lsXUknelq8HBkG+8wccXmIC
	+mnR4dTN1DpO4NQOmwHxdDaTBbinmoRFIS6xO/s0wjWPUUrjtId5vHYdYRPZftzPZ9nkmuqQldr
	dr6cXRlo+bGJHgrJNZKmVZS3JbMxno8q2u+DUjEkrfL6neFCXwVvTnPD9OIhVPSUw=
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607587b3.35.1796050079226;
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607147b3.35.1796050078527;
        Mon, 30 Nov 2026 06:47:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v5 00/10] gpio: make gpiolib-shared more fwnode-centric
Date: Mon, 30 Nov 2026 15:47:49 +0100
Message-Id: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaMDWsC/3XRTW7DIBAF4KtYrIvFr7Gtqso9qi4IDAmqbRJwa
 Koody92usgi3iA9BN9Ib24oQfSQUF/dUITskw9TCfKtQuaopwNgb0tGjLCGdLTB7mcKFrALEYM
 2R3yK4YSt0o3rCCjOW1S+niI4f13Zz6+Sjz7NIf6uUzJdbleQUiJeg5lightgrQNqFDNiF1Kqz
 xc9mDCOdTnQ4mb2ZFG+YbFiCbCGcSuNk2TD4k8WIxsWL1ZLWuBEWKM4bFji2dooLYtiWbHnioB
 xVrIX1v1RZoTzpaxmfjSK9joBXh75ua8muM74f5Jayh8hJb0urq/eTcgQa6o62XSSSlof/Fzr4
 br7hjjBUId4+Chj7n+Wj9A6CQIAAA==
X-Change-ID: 20260916-fwnode-for-each-prop-d7a6f90e7338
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4714;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=r5H4GZsdygFa8TBs/fw7hSdX9vofIg5/sx0u5NT5HY8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyaYel+22ukmQaXGQnl0ygx9vjUNamCziGq4
 bi4BuI2AkOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w/B/D/9AI/AYeA6w5VLG7y3rM40gOc6c7kAS00dMzSULllPBcf49Y2pjZsVt8+GA0F2zmg+diu2
 Nw98xy+4eSy3YVPDHN5QhGdllpFGyjN5GDp0eXUaiuI+ElQxuNoU9z7HJ7/SjdqqLcuPykmgzRs
 qurwf8pLPDC0XeswcPQZ3O89H4Av8S1m+nq31yOC9xlNbHQh7X5xL0vjzGSHn2U3manxtRPSoQY
 k5H2aq2u/P+r15R7qeFAWU1SAriJf748t/IcjNMBY4ZDxUvUPsuaQtgCYzaqv8p33R9TeWBjXVh
 jfzr3OfDANChPiLzcAUQbav/MprxqRGXLPyDWC+NoNAbAxq51XOM/xcJKHLPozWy10P8gZSXATI
 Mg1nkE59V3VjFPfhEuCW/LDb4q6+vDbVH8R+x/YBRxqrBtxERiNlZYzeLblzf63NcSej/GoNNCY
 ce/QJdFJ0rRnBfSZ8IvJVikeDKS32+PUU1mhPInXL+Ml+E3G3PB58mELkw6zO6GykAQ+83wjD+g
 FY+VxhR/HStOdyxA75fPnYr7PTa8PWoSMUWYnOsCzFuiNa1UIxG17iExRKotAGMRKkxnmwjILfd
 sHyV06C458PSNvU6c9i6LwJfuQ9HTB+WmI7l8X1b/lzU6QKBlrfUG2aGDgPpu4RkgjCLke9otgx
 GWyhEOEsh5wKd0Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: s4eakp2IHSerTD4q-qfksY0Fo0XQDJPF
X-Proofpoint-GUID: s4eakp2IHSerTD4q-qfksY0Fo0XQDJPF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwdRpVx8nqtno
 111r1k8Y7k2VdfH1ZGQjVISZBUz7DWgwHaHXHPnFp9T0pqllQT6ZyWCLohickrIUpDeSGb0O226
 ei8dO5EjhfI8TEoMZ97OjTWddGKLk23v/QIwAcDXKTbju2cc/ib6TDlBUzBNU2onsckTCYc7mof
 vnzUgNZZqTLJF7ooGrf9NW8gG6aqm7yDf+ljMvtIEUuG3KBy0pYT521xQVANorlT4EPHpoDitVK
 YTS/T5pkcvd27pUeGDh4yIwvTLA3jxeWxAU1XMH63VitoPzklwmVRfW14ilOEHnEsEQwpV8UvHg
 Z+4U/xOurdFEVYoOIY5iOALbgo7od0Vp3WpTa4fs+PVcAFefCvXbuJL16GbyAHp1OnUXXpeU8Zh
 n1vHZbYZiYPzd427aeWKM2IPa4KUigKaAOBP7jX1bW1oAnl6gOdEU9EekncGkPm5ORGtPFrVwbf
 NlobV5C1CS3xkuY9HIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX55dClcQZ217J
 wmunQq3lx6PMHWeDKcZYQ5HHuCJRtmrT6I6WzfYODxdfnRDD4cIXmibKdaKDDpO91JLgKbT1XrE
 dqS2NiYiOOI+9LoIB9F8dtUPHwO6iS8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8ca0 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=268TmXAmZi7PCZOmIe4A:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Currently the code in gpiolib-shared.c only supports OF nodes and uses a
lot of OF-specific APIs. This series attempts to make the code more
generic, ahead of extending support for sharing GPIOs to other types of
firmware nodes, by defining two new fwnode operations, implementing them
for OF nodes and using them in GPIOLIB in order to limit the OF-specific
API usage to only a few places guarded by ifdefs.

The new fwnode APIs are:
a) property_get_names() - this closes the gap between OF nodes and
   fwnodes: OF nodes allow users to iterate over all properties while
   fwnodes don't advertise all properties in any way at the moment
b) count_references() - there's currently no way of counting references
   in an fwnode reliably: using fwnode_property_get_reference_args()
   does not work for empty references (e.g.: phandle = <0>, <&foo 1 2>;)

The first patch adds a CLASS() for string arrays. The following 6 define
and implement new fwnode operations. The final patch generalizes the code
in gpiolib-shared.c.

Merging strategy: patches 1-8 should go through the driver core tree and
be provided on an immutable branch to me so that I can pull it and queue
the final 2 patches via the GPIO tree.

This series depends on the series from Alejandro Colomar adding
strprefix() as indicated in the b4 tracking.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v5:
- Take the of_mutx in of_fwnode_property_get_names() to serialize
  against concurrent modifications of the property list
- Rebase on top of v8 of Alejandro's series
- Link to v4: https://patch.msgid.link/20261126-fwnode-for-each-prop-v4-0-d4b370ecfd52@oss.qualcomm.com

Changes in v4:
- Rebase on a smaller bugfix subset of Alejandro's series and go back to
  using strends() instead of the proposed strsuffix() which doesn't
  cause problems ATM
- Pick up more R-b tags
- Link to v3: https://patch.msgid.link/20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com

Changes in v3:
- Rebase on top of v6 of the strprefix() series
- Initialize variables managed with __free() at declaration (Sashiko)
- Unuglyfy the usage of IS_ENABLED(CONFIG_OF) (Andy)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261113-fwnode-for-each-prop-v2-0-4edc23d5cf50@oss.qualcomm.com

Changes in v2:
- Integrate the series from from Alejandro Colomar adding strprefix() into
  this series as a b4 dependency
- Reuse the existing struct strarray in the new CLASS() for string
  arrays
- Make sure that props != NULL in fwnode_property_get_names()
- Replace string.h with string_helpers.h instead of including both
- Tweak the kerneldocs (Andy)
- Use size_add() from overflow.h
- Mark gpio_shared_fwnode_traverse() as __maybe_unused for !CONFIG_OF
- Return early in the OF variant of fwnode_property_get_names() if no
  properties are defined
- Add commit removing unused leftover code
- Remove useless alias variables
- Link to v1: https://patch.msgid.link/20261104-fwnode-for-each-prop-v1-0-6e28fe1c72c4@oss.qualcomm.com

---
Bartosz Golaszewski (10):
      lib: string_helpers: export and rename struct strarray
      lib: string_helpers: implement a CLASS() for string arrays
      fwnode: define the property_get_names() operation
      device property: provide fwnode_property_get_names()
      of: property: implement the .property_get_names() fwnode operation
      fwnode: define the count_references() fwnode operation
      device property: provide fwnode_property_count_references()
      of: property: implement the count_references() fwnode operation
      gpio: shared: remove unused field from struct gpio_shared_entry
      gpio: shared: generalize most code to firmware nodes

 drivers/base/property.c        | 115 +++++++++++++++++++-
 drivers/gpio/gpiolib-shared.c  | 239 +++++++++++++++++++++--------------------
 drivers/of/property.c          |  44 +++++++-
 include/linux/fwnode.h         |  15 +++
 include/linux/property.h       |   4 +
 include/linux/string_helpers.h |  12 +++
 lib/string_helpers.c           |   9 +-
 7 files changed, 315 insertions(+), 123 deletions(-)
---
base-commit: 7922eb284658942bd2414df2536cadb2a1d7831d
change-id: 20260916-fwnode-for-each-prop-d7a6f90e7338
prerequisite-message-id: <cover.1795695151.git.alx@kernel.org>
prerequisite-patch-id: 82777ef50a2bc99b1e6f163a2dfcb795093d391f
prerequisite-patch-id: f2667cbc4cf347427b2dccb23e19aefff373b3de
prerequisite-patch-id: 62b224f17ce0f2e68e8963de1180d9764dd24fe1
prerequisite-patch-id: 49110713d1b10ae2972ae738da383215d9be001b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

