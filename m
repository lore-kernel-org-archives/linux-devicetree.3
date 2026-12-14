Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251789;
	b=CINUS5Az8pbYmVOyGdjQqhW4Mc0c9wzp6uLMBnEttE8Pec9buLQC09Kr4HTQ2EGnsYKM
	 9HAm4vSYJ/11JZDgvQL6tuKacxDizTZHSmgembhWojMWK/WnmUyfWJkV9UpVa1BS5ebhB
	 aWwZdLIlOD9wgCfOXsaEuVv2iEOCrPhTWJV1TsfuvOwvkyAMWQFwbIKo3y17UnbcI0jW8
	 Foh7s+2vAgaBTSY8HzvU9ARvQ2Kc4tQysTDQYrb5fjfrWxTd+xrlCUwc8uhtLrZFNbAbW
	 jh7ayAz+lKF5W5+vv4VmuANokN946QN0o1GdVxSAtqjoO5Cbh8v7/kEhapQxssnUmvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
	b=LAy70NVJvFLg0aUmX6sf9UHd8siKAmp2ihC41yQr6lpsdjzi/P9WmYegZmKTAyLkBc+d
	 PzRPtbbuvR3QcS1iIAjARKN+cm02o7KF/OCBtz+ro8oAbjqwdeNa7a83q/22yMJe89hML
	 eOfFAHBL/BAsH+k+Xl0jKdNty9vqtZH61x7tbbx0WyRkNQlxzoYp3jlRstKkFV0QlDx8V
	 HISse2l/jfe8HmeIy/5Un61JUXfl9D69hNDaVuIZSk45RpflcNJWoUuQW3PcVhudau3Oj
	 4+qsi58lS2Ka9OE2EzLabdK2Y8Mmt8sDAHDhwd+PL2/9bNsmNQuNlMHJ4WkpsaTrgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmkoyjDf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHmviqGZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA855606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA855606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmkoyjDf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHmviqGZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHWPv633942
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+w3fy/yidEHj2+GHYDzkCanJ
	MdxW+RonauTM/8hZMBk=; b=SmkoyjDfJ9xUE1TUcSaNoNZXJB/wYd5t9FwtQhgS
	RV9A1DEQPRqAlgkA3y39JhR6Jr0S+9Jd5VN19BGKaKZ/OCAtfb3wgjnCy5sFxrSy
	pYZ9gIuN4nxWWkWwke/TkL9JI3meVMWNzgRnOA6c/uV2ivmCgv1euGrEfRbg+Tp0
	KKA/9Zw4vFbWfeJFl//h8wiOKZluzzflvn/6vJ4vZc9AL4bagLzQJCez2E7uHrJ1
	mx/lJ7gk/YYWjtxIG5TZ66SWdSzfukVRY+z18HC3qcOSL0Ikhp9fmOyAb4i0utb9
	VboBGcztZf8g0+aS5sYlNRY/bqyXeVL6TnO4PYGFxawD/w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:27 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99081ea787eso2496277241.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251786; x=1797856586; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
        b=KHmviqGZardvaq/PLX31C+8tTwDFO1/bq/LnHvPmVpF6897NlhyYUUM+qZ1eviaf57
         Bcx+yyz6ML6q4/bauYBozw5olLhTdTnbWG9N3WIyKso3BzGUBYJupDvWyGRZmXnN3f8f
         FJIqy8Yx1IpCJx8PHAQYT9e7pfXiIjeM0qBF5h7pCKqR+r/MnT+5F1nD6d6OyQ/yt1UO
         HEBzXro0EG3M7r9l8fsyW+kogG/GNvGW+XsrBMNj1Bt+JaC5Xgt8pnlpREUQDr2b+8GQ
         V/RBU07qVPXaJ+7z8svX37iL2ANX+1XvFbLz1GBS+MZHGWnXz2c6fjmWN/oNYMuUqQDb
         tXsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251786; x=1797856586;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+w3fy/yidEHj2+GHYDzkCanJMdxW+RonauTM/8hZMBk=;
        b=2gs5O95AGDFTWnkiFUzkesnFooFxBIQi/V+F9Y1HcJ+jQfiz2L25mumt2UFdoLG4Qm
         VUwjMdz80NClHwx+n7A4YjPpWyYmQ2UAciH9nlKd4onhbqdSfNrMdlydYx5Wku+DpMN6
         52zfboa/p5ygXzDXiczlP1V4SI2/WdDc6zMDdfLHU+mDt7+rd3V7uLKQVvcz+etUKaix
         uaEk59Hfk3wYZ2RTfjcP/YoCZZmSyp2Ybvdl3OW0TZj5SICsJrqyy02ztZs4Tan/XpzP
         yIRJYVlWHk1rgftns0eBtqRh7jdqkR2mx/KvC1Nn3HWqUAwjQvVWPmaYCiSxT/ppQhYH
         82ug==
X-Forwarded-Encrypted: i=1; AL+hErGBpMElWH1BWhNuQH3VFGvhubaDzBruxawY97qrYbS/+FihDpATtPGAzMcuts5bIbYAoIE8ft9sDheP@vger.kernel.org
X-Gm-Message-State: AB4q+uGBHew9AlZ0zi4yXP3bEgfKStb/s2D9zrFocsM+y3voq+lcN4LW
	fuwuaPvUEyxsMTvpQRV/hbRgYsZPsybU6KMjIEY1q5bEDInxI9y0yId0DRz9taHYmobAVLp9YaD
	ZVJScPCrty/dz0nvphcM7UOHewpbhryVip0OBOgncn2HOBV2YkP1qRVbt6ePcO1q8
X-Gm-Gg: AZFdTZeYdgtUc6URvQFiku3bVUDsTVATGcCoSg51Da6P/o94a8aanlRvSsQQWXFiPFp
	EPeG4HM7ts/+60Aq0q5qJkGUZM09GEcgUGoImAy3vNvzb2xwHTXH8/K7TAfJ4dpuTWK/EmJSmU/
	7jXZzsraaOKgO5IGKMmeosVTEAajzGSSfORRBinAda9fUchG44+O4IFuEXr1ezGRU6NwSXGCdsk
	f30u7u7cfqGbYu+F+xPfh8h7y8A6WdNHw0JJE5I7JKHVd5obMrz/u8Yj+vFFEs/E6WS1M+WRVpI
	sktkeqyIkd041JMQ/EpjV+4MzJCPOmIjlfRZYAMUeU7rAwjwGyVGKIC4JdeZ1buy2uqJGV8qh30
	n8Eq6zII1tZpPaSiJvWM/CQJ0v/UuuKeb8BtFndVKIBFBAagcEVs6vPy53X+jo4BIqZRQ0oQO
X-Received: by 2002:a05:6102:3594:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7db88cd71famr3655871137.19.1797251785939;
        Mon, 14 Dec 2026 04:36:25 -0800 (PST)
X-Received: by 2002:a05:6102:3594:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7db88cd71famr3655858137.19.1797251785301;
        Mon, 14 Dec 2026 04:36:25 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9837669f8f.37.2026.12.14.04.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:23 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <44ojijai22qdc4ezhspzpaqf2i6zf6cqgzoww4ry4jptf2exbk@7ekkbw5ipvmi>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/N7F3pAbPMv4
 yxouwpnNbUlw90/tGCGPy25+thqSUkT2GB2W6xyHx7npiu9ccHT3wOEpFGMCZNTKyypGPY5dzeE
 VY0iBDHtRfQSX4GRoGoWlTdQ9rnlltE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXyxfFEvbi9ylV
 vMjPJynbPvzdMqD2zIlMTp1S/a8gm9MclkQ3sW0c6enWVYp25/H5GYXAv+ls6eaVjTClMELnYH2
 owqugED+LCogCnsh+UTS9v8A77HUDX8oS8Yx9F5jLstrVZJql2wlrA9NjqKle1xWTZ9SRXFYkl8
 tdjVCCJsIdF1yOYoU5a8Mxc1AGkVKD/30OsisNsBSHysiYTyuTIsXU5jM18dBdK1WxgecbpNAUJ
 ugKRoUCIMBwNbFSnr4MeGS14IOgqgZHUkT9NHE7S/D6bknzj1c43NhaSFJhCsvJ+xbES+qcVApS
 +ovMM3HeTzgnX/WsLK4VIzXpExGOl5L0n9UAhGwtwFQUYlSrpZquhmZE2WAnIMF4rFFn5DufTXe
 w+FVNFHaWFRXYNsaceMss+sPtvuHb0IvkBh++2QvtgLr3p8ip6l7T38lEVonVYgSpe8wSvhbIQb
 DgPN0YHems+tiV8szbQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe2cb cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: 4sqFOwxS4Iq4jKwen2LUH7lFBV-phfTX
X-Proofpoint-GUID: 4sqFOwxS4Iq4jKwen2LUH7lFBV-phfTX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:32, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
