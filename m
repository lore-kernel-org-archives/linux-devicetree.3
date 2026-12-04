Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365361;
	b=KPqD8DHtWhcKD2X8J5buQ2inO4IbUnUtxVh1pFFX90GweEbHGj+PWU4Kxi2llVpNAhLm
	 XvenJPXY+kzf0SNER2vdIG29mkNYpyZPZVIEnHkKT/Xxb4mNZtx0TY3bmInecrCohJRf6
	 ok1+vV4TxQjHaBECWb9dnzpeOcaD3R2FKRnOgoFqc1ucHvTUKYDiNujpLeWeJbD92snTa
	 l+PRUoTd0KckR0QOwPhCtVqLj1brC+cEL3zjNfKtfM8jjqGYgPdTNgKtUGISA6SMsx4xv
	 cwSj35HDHp/pzrj/BW1caSTxG4l0dtxEv9CXD+E5tPfzQFzdHBjAmL73ocUUze5RF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
	b=2m7XaMGAKV5K6bYFvsQJ/tBWrc6h/EQVYaDncO3Qqv6XqET9aungyfNtKFONx65dHEl6
	 0Sl009FPepmcA3lqJVq2jcKqzNMEUkR6eqczAy7Eq+qqVlIR84DQEbNGMXCEBg5fUGAhl
	 LnWMseq37nITInelt4V59/uR7xJXtbAfnHEGkNgSF8j7iETs4MlVg4SdBIvQ5Sf4bVhvv
	 Tmqk66u0JnV/OzoN+Cf/b/OQKhNeXlWIuyrqyWJB6WHQWcmL4GWScRa7iYgrLIe56srPr
	 WJxGoRrzdK5wWkqaSPI5GiySmMgXxi2kJnkcfqknTpTqeSib5vnVqat5mkJ/rHIMs4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFtpxDJd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6aJfZ4N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B51606A69B
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B51606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFtpxDJd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6aJfZ4N
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KFJe3656376
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 06:22:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=; b=HFtpxDJd2IITLFvN
	hQ2d2BUF+3RqKUk6QNh93da5G9TeBUHsG06RU8hyY+/zH9wnPJLj/HYWernKgbw0
	5MNRzRy2gyWKuwQLtZkd4CRxQQ126P4hTXCUZ3xZ1EcweBD95h9nIHP3kk31yuiJ
	HCvnyqJGTtgre7R2JVpVO3eX9PTjJ0rNZyNajXv0UrRpaJXTXMQJIJgfM2YtUT+Y
	dE9qUqCyZuCjFw75eAAYEixhCz2JNKPOc0NH4ChrMZJXoyX0ravMnDl9b9hcoFBM
	LEkCcAKrfLawqsQEBLWrB1d8XyOxKYLOMCHf3wxrITgRXXfEO1UQ9jyFToGO3FQ/
	tByp4g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w87cy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:22:40 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so509208a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365359; x=1796970159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=h6aJfZ4NUJbdNLR3O6IBY5PrhgLCN5TUTy0lGGi/SyNuTmutXA+CEayb6VqUIiC1d9
         Gg0JY2XQs6a1EEau03Gx3lj/uuzOzejPbUNjbAKMts1fXMTStTHWPJ6nLb93ka1ORcGp
         X/2LsbMQce24rGHOaCoF291wOrTahCsRJgo5635/wYemqqivME1PFnB6LbClxTbChpTP
         4i+3XUSbennGgZPnSQ7mjfVY1kqLFm+k+mz/RvIcadfBIzvCqpp18+oHdBHuz4FAG7fq
         x++jrKMrwIUQi6C6d/64loOF9bJn2ae2p3quAoWi9j+o17HrI/xUxqtazGz/itWoX4s3
         TAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365359; x=1796970159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=Dv5nHObOcGyxWzUtkbpYhgbIgzgI50v7/xn7p1+rng9jPJ7AOExSgIdszPuapDLKOI
         IZx9iqWeLDOMlPXi1ShQDwgC2DiG1W7GXZvnSpydIJXAxHQ/S8emcLJG6A7pcL5KWwHq
         8qz3lg+KMYZGVm+P6VozaWMVF0ThWcasUOjHDbhesXHF/HxlaIrETW7l+VVg9rRrfeHx
         krI2wbevQKdm5gucyqHk0B4oMjD+kqUPWmS1WYY1aohd490xGsb+rFA25tUUiSUCyWEq
         ZhjdW7PGZZPtfr8fToXW9rVo5RMLcRHCEwIggNR9R+Lr4ZO0ni990PwDMQ9xn5WquQlJ
         5kpA==
X-Gm-Message-State: APuU4Z8YdwXnrRhKr4CFLuvF0nyBRborMPFFkDMo0J8kw81Up9NKuiAt
	PaXOalRTVfEY87VjcGHvMRzb2zwnLyZAI+usy+1g1WxbWd30tzuTwT3kENt6MRJNByRu+eY1Itm
	DPolW9YTuuvw1gkA8LdQnPYWMk5a1m486RmTlayuwZdkULHPmW56vjC4USyocTgv+
X-Gm-Gg: AZFdTZcTBKa1CcTNQFAOn33EezqLsiTHQWsA4oBedwjsII6skeuDGb9FoGXF3aCl6ip
	q/s4jDNwn+1N/uxMtc9FzWrk7cPHiPhDN9V58meXnt1uHHHbIPL3NSZRbjkkRRnPXBqLaOOx+kH
	yl57O6ScePD6517rRKhx4KJIP24u5r/1xgXvAhNT37xCx9ZFkQ3te6jJ3aOcQyl5Nbt/3YGsshl
	uIKfm6lfjBMu30PU1AFPJFCgqW0xDVDcmh1lkGhA/M1fqQAMMpQy7W/RwejB4MrFNnKvdKJP1L3
	0MFGEklLfDHln7psUgR/8N8OE8pzrzvNth89bokzNwu95XojN+A83dRK4oC1rlTO5+NIGfu48b4
	jzG9GSXqh3kiw/UbPCwXO8J1YbVM/2N2ywvneMlmw//IRTsBVyRWyvdKbeNtv+Qx3BL3cmvWJJr
	DOKxHJ73AsxyglzTlcfONl2DUH9r/m2kA+
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr809839a91.67.1796365359163;
        Thu, 03 Dec 2026 22:22:39 -0800 (PST)
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr809828a91.67.1796365358677;
        Thu, 03 Dec 2026 22:22:38 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:38 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:27 +0800
Subject: [PATCH v5 3/5] MAINTAINERS: add entry for Qualcomm Ethernet MAC
 nvmem layout driver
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-3-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=833;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Nfsp9UqMJ6DiQf1+fIzWdTQtxzeqAyqb+1WupyFMJTA=;
 b=jtpTqDuLgr7JXT5YKwuESA+YzCq4TkvNsneiTl7cPBN9ZxnboM5GcAiEDDnDzR9341Z5JGaY+
 mO3N+3KogdzBOLpHGVO3aWIBSzXeRO0e/f3fr5ooYKWA4Y8VJZvxAtX
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX4sK3S22kfeEo
 sFOPTM49/3CjmsiNqy0l6ZvHXbKFQW3/gaNEfy1XdDr3EvxBdj6GzC+1nw9O8T/JRT7V8naZLnr
 Y4y5Pyhg89+uytxlC1dZpr8OXSiouk/McLnKkbWLqaWd1PWZhf2kE21/avOLKDnjreRU76SxZq4
 UZmudlZKnnLldR9OumyYDUsiP4d1ffPn8iyYjvgba0wBvRAgAsmoZXyAA3B3Rxfg0BTbGleJz/g
 SalKouBcF7qZWC8aIzsF7AFN8c/1rzYmZw0RP4FKRp9RmL7yMGvfC07cUZ5QYjQ4GdifFSWsoG0
 OuWKJIubO2/50x1Ff08A2reXi8r1LutjzXB4Q7gcJWwpSMkPuG8jpjEvheoL/+bkzeCqt1tmryU
 oki00kwX3hCcxnPI37r0Jueg2jZWMyEjgmMb78yc3dNiBc4eHaDfu9QrQETqPLNRZ/pfIXEjBNk
 9OdSsRjNIy/vpC7GmZA==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b125c30 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX7s03YasRfPCo
 XseBduf+PEDcRWac+c9xuNlW31/lVcdP0yKaGMtyCFgPAZSzTI5vYHYj4PQ8QHdA+CCAszjt0nf
 wH6eUgQh997h3Rl4CBHAByIplovG5uc=
X-Proofpoint-GUID: fjshNcV_UvubT7k7QJ0ALLm2fmLWuHWN
X-Proofpoint-ORIG-GUID: fjshNcV_UvubT7k7QJ0ALLm2fmLWuHWN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Add a MAINTAINERS entry for the new Qualcomm Ethernet MAC nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..dfc53bb0bf7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23032,6 +23032,12 @@ L:	netdev@vger.kernel.org
 S:	Maintained
 F:	drivers/net/ethernet/qualcomm/emac/
 
+QUALCOMM ETHERNET MAC NVMEM LAYOUT DRIVER
+M:      Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:      Maintained
+F:      Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
+F:      drivers/nvmem/layouts/qcom-eth-mac.c
+
 QUALCOMM ETHQOS ETHERNET DRIVER
 M:	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
 L:	netdev@vger.kernel.org

-- 
2.34.1

