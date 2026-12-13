Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148546;
	b=No5yo9OmuG/uq7HnWnOl8bcdUw6q23V5zteUJw3yD7jOJskMbYSlutle5eGTZ0notRjr
	 haVNu2UPV1fyH3eRfefe4myBgXCS6b1+j9BxyB6iBO3rc3aXRJbdVfpfQx2YATDKcjsmB
	 wlDuCiiDhl4UJNwh3oEIDGkV0bVwR1XKtvK3Q6WvZXwsCjTwZ/vUnqlXSYpvvzrCID/wX
	 cYsJh6CTgbSAgljFB6SGYxtAnr5Fj9F9YKTw0TjwDoZn5dFcEJ0CKYyypYuX3Xk458Poq
	 auwkxxa8AgOqqRdztKrB0R8yWJmn5hrNU9urG2Q9Yh/IFKbV4vbe8iCOKZ3fqgz7WYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
	b=qRVYjguFSff2HEomyvMKFJjwfOejQqzBLjY0+Bl/2QplDZoW1VJfxUczg5d3E56O0oBA
	 m81MxDBm25cBZW7OTLhzy6J8CHEy2uI9+ANV8w4HugfNSuy1H1ZS8M1BhZ88iKfhCIXkc
	 zy+STwGVlox0UPAxHA2T9X0+PkR0pPNtkxhZ0nUUpqONROtI9jzRXcTTF4Ox1VqT4qo3u
	 Qpu8lqZUMS/W3Ws4jnIio/46hDBbqyUC4+jm0InRlIY0d1HwEvjWxeJS9hnZZyEzROLGO
	 Bdpl2olTzj2LuOUSdcSH7ZnGrt8GGbc0+Jp6LIziLo6tLPZk4Noi95tnZQrzx2S8zxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S/FvXEc3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNqJ41lp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3B1606A32D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S/FvXEc3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNqJ41lp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaT552188432
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UWcpPRPqyni
	rg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=; b=S/FvXEc3R1rEDtQOAu/RW9N4P60
	Oc02AtA60MFBT1rdIF9RtcjGs8BDrF1sHwjbRTqTqXNgXp39IY9K7Hlm+hCN1QcL
	fDC1LhZTBB7m2hr1XwbXDzlsjJlzrfOn3oXE7hgLxQdvEF3iLpnicoA7S3tVSx/E
	v2xke6O9Fll0zrHaJxWqxo5i0cBgpWSm554abD77EK4kJ0/I0ipkji2MWrNijf8G
	nhkcq6U9J6KAukCMQl47xepL7XYWkbvqQpyViHg+xJtC89kHSbbpRs5NZICk1PI1
	bFy6HuBNQtVJWOTcdO0y+saWs5i7m+Rv7b+A1z+Yju33rq3R/T5Y+9Db3Lw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso2961823eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148545; x=1797753345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
        b=jNqJ41lpL/z9TF5Y6jyDS4MberUBwus6Cw75YqoqEIVe8EM/gyF0h+7FYdQf0SDaXF
         +b6iyXCF17IF//PBZ77P6D80zXBJDHWP3ikN8alMWmCgsx8Kl3L6vUQJAFs7X4dUlEFT
         VaU7zG3+RArhQo3+s/iS//oa8k294pPHVL62zq1w5lb4bumdhYVNedqnr/ZywCLwPmhe
         4v+QHiiDNA8bqM3smYq72PkMDoxfe8eLLim2Mk2HyZMJT3FX5MW/7NV9JAntJjGM9Srj
         l9SbsT70m49b4TPey4i6GHrvrR5S9O8sJt2eG/aLgTFViY66flENoC36lIylMY1rVSZI
         Y6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148545; x=1797753345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWcpPRPqynirg2d3e4TzaZM5YnLq/SEt2ziN2jsG1Qo=;
        b=eNrFgw0k3oynldmpg7t/R5i6LCfm4Zrwg6MrCO5hDVv/mJ9x6kb3YWF9HuEhzMKh1D
         SDRjpe4FXlwM+02ofEoieDmk5xxyDv8c+AdG4if8LuLhRvwQzdR/ufW6AYWUhn3mAPBW
         h6bjrKCSi5ONv/f6tR2iZWOMqEh+s1x9SPi6jUgeYN6p1TRydFbiauYgMV0JgeTZ8aB4
         dbVev05pi+PwxlAyl/caZdySfcmjzpUf7sYMp43bboTl+4Pok16IhRTnhOUuv9Y8B1Yr
         7Hx2d6b5mVftJgJ2dPIC3bA7gYMH4v/T/mMXE1kX6/fng7A6/bU8yF9LZaGu0NStne44
         CHRA==
X-Forwarded-Encrypted: i=1; AL+hErFTuzWOC3cLMSiDi1+9uUL+FSh22i1hhtMtqlia977zey1VJjP69QgopL89DcVk7hWXeO14syHhNz+A@vger.kernel.org
X-Gm-Message-State: AB4q+uGo0J5TXWmWgbDtR6TwS9xrCddaYFSWe5vDu/2mKJFmHqYWnQYl
	9L5ju+uo031xMWXwiTtcOjefHid+dNSyLvW1Q/o+6LFTGKYTKpUiljNydEvPLpwPZ7Kh6oNxYNL
	NgxcTp8WKC9WNL9V0KZpCTl/AFuXK7EBzNXs6uwN+wZa3li2GSUoR8ObH1dcRqc6T
X-Gm-Gg: AZFdTZeO9tYz8YrjyNC4KEpd5ABTRPjTym09KH2ACiunT13FzAl2VpEoleZ2ImGMnUu
	X3VrLRywLYw6PKRgY1P0eHzdUaqkRLgwRVqqWdezChN1jLhYSnSzCHpa11GjVQp7Msfx8sva4EJ
	Euv98C2gQaX9jPGrgPdAbWQMLD+yTx0qMOaaNOyNvttPYNWdlwBm0+7TD6TDyaZhrL4x/FrG0OJ
	504OaWt1LJwQ+WjjEXwFJca6fno4lZoIHHOGnAPko9bN1XeK2XRY7uOUd1w8QQlMquo3kpL148O
	/lXN/1UOwpsEtzjdsUHzy6avDLks4n6DNCFe/tjZdVXBy4g9hq4Rqy8XGtPhKJythJFWsiPXyGE
	rAK9fGbJV8uiDvb7ZBwHHl9hXi0fQ5JXRO860su1mew92xh0diL02/ULBa9oVsI+2WP7ORZ8znI
	ftWzWSZn1H3sSxWEc/R/3TPNVHZRgEy00jhvpNxT+7Wqg=
X-Received: by 2002:a05:693c:3942:b0:389:cbb7:257f with SMTP id 5a478bee46e88-389fc9575b8mr3371391eec.26.1797148544602;
        Sat, 12 Dec 2026 23:55:44 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:cbb7:257f with SMTP id 5a478bee46e88-389fc9575b8mr3371366eec.26.1797148543967;
        Sat, 12 Dec 2026 23:55:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:38 +0800
Message-ID: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2VPGFfmAdJzJ
 uMsNVv4A9AmnQTRHOPKa2nmyByc3gmt80cYS5A/U8u2IH2Y47m5h4vkZSu0dgGjzs6i1MnUboKD
 /bjadrZQaNC1uH1KwrXO+8N6brudA6ADLbNLbrDFGBujHPYM9xR8Q7ayTt7D027F5VRSaYdKeed
 Af+cXZiigmvirwKkG7tb5a7jRQzzE1Z3rX6s2w/2ktuaqG/bK5yHC5avruspPdKOt+ltEWZmVlA
 LFCMKmFStGctmeUIyRzLQi3FuBe/EJs1cadp2Jb8TVMWBU05DKLuEmQMHI+i6EwDa/tT6fjVnuS
 7luZGOf8ULJjtF7+5U0kmCRSzwXh9PlPOq/fOP3/rEah2jG34ClemxVJwH9sF/ukAGQXcBlBhK1
 bKO5bFsRWAswGYXIph0C60BpDqr+qf4HwOK9nHi8huGbnG+jAFgeGz97qxbokkSm+V9VlIDVdzK
 mO/wYosZPqDb9HBV7Mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX9UT+PrhBn7Vm
 Jy1veo1wmxyv9q8cppEmFF6OfN960/Wv4Lo557QcbVIi60+oS+VzXqHq1AJUNkrMdhR7hQHG28U
 beBb/2Qb1kEUxPirseAk9Sd6B/nBkcQ=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e4f81 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=pFukVYpJP_3fsnqRxEgA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: rctg25HfnKlRMKzQ8BlWr9OixOkjXrzZ
X-Proofpoint-GUID: rctg25HfnKlRMKzQ8BlWr9OixOkjXrzZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index 0fca9662c64a..5d96113353d9 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -392,15 +392,15 @@ compute-cb@9 {
 					iommus = <&cdsp_smmu 9>;
 				};
 
-				compute-cb@10 {
+				compute-cb@a {
 					compatible = "qcom,fastrpc-compute-cb";
-					reg = <10>;
+					reg = <0xa>;
 					iommus = <&cdsp_smmu 10>;
 				};
 
-				compute-cb@11 {
+				compute-cb@b {
 					compatible = "qcom,fastrpc-compute-cb";
-					reg = <11>;
+					reg = <0xb>;
 					iommus = <&cdsp_smmu 11>;
 				};
 			};
-- 
2.43.0

