Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121305;
	b=0QHUtCNTgZDKlCosCGzEV+Me2pX11DwEPS2GIiMmb165P2gRHy09g+CjPlC2XqnMSJ43
	 RKwvFBVaHjOukQY1Em/ovw0e5iaywRL1DMINxFCcmqBWCmoPH+a3Dy5X0+5Sm87buQ4me
	 Co3YhGOIW37WX+jeWocgpw5yqsI6FvDMl2HdZty+OOAMq4bacRmuNqE7Vp+HEwk+/uXfr
	 8tSRtZyAGOkNem1qQZb2FoM38lBT7890Woy1+Wboy7+9oUPGGIMav5YiEGhRL7Il4Cvo7
	 c1p87HskMnyQXzPYfKC2ksfKJnZ/6GxwWSZsGI58C+lOR8M+d5RYzARl3HLANXShnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
	b=Rp2YHgX5IOs67LO2sOxA9o/I3ZJbKd1m7R1rPosZB2F+N9VDATJCaXfjFx4U5v/pPvpO
	 LvHL0hsEw8HhK7HEnwlgGgI6+x203Mtvh3ZD8Fl+rqkRcsPtJ3F9gVhSmbpFqYn7nM7BI
	 QXyudfdjfQVd2BbkbpNSbhcZW9E9Y8DL4wBQc9Of9JntSb6WREJWQ38pLVCGLv1krGq73
	 Pvm+DIVjTM54TzMzU8ng2JIvjMNucZ5ONf540ZZSEZcKgct0lNDETq2UOhp22YUi2MAWD
	 E6ek/qBmbSCIzPoJVzD9G/xyse3B0qNwG9ye5zT9kBHt1V6p4NutJxYhfFDD61JUB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7162606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3wcF538291
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PRK3mmVUUS/znVl/waWgxjmI
	9h7/B/YbSd3390pSIc4=; b=AuMU2xovzJw8v4ZkEbj7ZWbPVWOzUz+enmKoKGOa
	JSkTs3Z7y26loVnT0wGdIWcqD7SNxcG3Xa+igccsuIgeNkDT9bBt3rZeoCXTGlNn
	ekolobsTTC0HVWoPan76f6V7xpiw51sHyWrPct0Y1O2o+qs7f8auo3IO51YbFvxm
	xjyNABWEtlZ6C/c04nft65JVCnyJ2LA+WBIs1v99hQrF1GXekl9Ox0YHR6iBnS0k
	3mRzm1yWchAbZYcZFOrxqmBXiCE2BDw+wVkxR7MB+qXdLv7u6t6oFT89768IAqqK
	D6VOhZ5hSa7l9C3zvn6rQhDTEtsuHY0X744bQIgZ8AjvBg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcv048-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:23 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0d4cd685so1707196137.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121303; x=1798726103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=BLh7n+eH8/04MwBeVxKxYOcucNamqoKzHZnuAe2OeRszR2u6HTXA8Ai/Jhu8Ih/rTr
         vBa6A6AVHfDGQtB1/bZnQMc3SgWpqZzTCsJy+InAAIOXWJyQ2k7RmCn+A6MtkP7Kjr7G
         /SaJOTYXuG64e++gLKREmvRugKxAS7uZoy2rWR5HnXQK31askeSlrlcFbX8Rk4a6Dsw8
         clqatmn3Baexpel4F1xKFIsc4BSjxM1ai/A1QwJ4m00yaFCZFivH20yWrqGnTb6Bz9dq
         PQh4KAzC1rCjhLq8GTAPmiJLODNL95m5c39qZ2IVgquV4a3KTKSoRJoB1GKn1eKBk+qS
         bFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121303; x=1798726103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=dfkj27mB8eYrCqq1gNOI/1oMynFYPRBFfkB9Rw5fj00CZ6lDVwJUzsn3pb3xxZA9fG
         wPdElzkrXT+OfZbImgfNLo3/BvWEmOGpLykL6AvbF/F/Qb/fqedllNRP4pWMXbbuo8t9
         z3gP1b3SDK4n3isYrDtc8OWuDsTdutstSIwIlOrIcnx4C+oNu0gMeoMYfJ3H8wGBbvXY
         lqJ0umtPaQrt2E2t39mSCMePexdr9xQFOLIHJ0HtC1DL19J/13ryfAu5XfWeNwAEKvON
         Fy4FN8Eo7CQbKYNj7f2MtAkBPsJm+ryeFKiAnr/vA/Jz4ku3nxioTK94pZycWmQjks70
         wWIw==
X-Forwarded-Encrypted: i=1; AL+hErGeTFCO/GPnBJoeA2JKdr0uC48uzjC0pW4VAM5MuBoJYAaGor53vWRvatMshyJXhg6dyhCiLgmx1Nqp@vger.kernel.org
X-Gm-Message-State: AB4q+uHlFyZWO5260mZr8PpQZLp17pvnVcINWefZ+iFe11oiwW0846ZP
	T6PpHgjuzSu8M8jSvOaxddNuMCtctvF8z8GhXPqLXA2r5p70vMoUZflFEtBkXlji2mGzyC11J1u
	CHG9kxsZn3qs2iAWBdUWkaNvd/DRSTUp70mBf+gg2+LOkdDHXmXSgCHKwmTD7UMnZ
X-Gm-Gg: AZFdTZfwgWWPwtDwNMn2UbIXzDJ8Y9AvnjTr/JuC+Vkb3r7/ta7ZQvs/s7tp9ox9bWu
	QD0biUo5mwe7Ashe/rk4J+Uy1oFCKX/KDsFfnMDPGudNKg1DgZhSNzAiquGMnoKVSVgtsfMwLsO
	2IfkAaIcUELmeyHaNnWtUJjZF4y71Hau1R4MlDHRu1wdEPfxlwg3SCxkAssM07ZyhHtujwFw1ex
	p6AeN4eWObGvPb8gA2iRuhrmtiehy4tr99C9oXieiUc9lM7+BGuJszA0PWbJXD1l0lcgrufulS/
	dKEgnetmsL4zkEk3SYZQjY09j96wYywilETS9mLJC42y8KaG3VOSCLL7SyE9s8VK+TBLhFmhf4w
	re69XyrywPNx2BK5kVrxhSRO4hDcvc9BJJT1ZN+jWSdTJq3Z/WHkYpLYx86nDntKfsWeu8fQKTF
	qW
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688731137.15.1798121303144;
        Thu, 24 Dec 2026 06:08:23 -0800 (PST)
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688705137.15.1798121302585;
        Thu, 24 Dec 2026 06:08:22 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm450144785e9.0.2026.12.24.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:21 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
Message-ID: <oe2fdsmxoj7lr4bmjers536g7qgvtjyzq3kmqwp4rhz5qjv7zu@sto26y5vk2vz>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX0eF3Rc45WyXY
 fbTrMtyMFuYXebQ8wMBmnniAhSpzSidOX/w3qI7GYxL8MdATJATtfrZKHTMzGmcLhyaX90jAOad
 GscZ6Kcd9/4eokDPNC4yhANSXfO1nxE=
X-Proofpoint-ORIG-GUID: OFzJ3FhbBM8cXVYEk44Abta8sDooEuy7
X-Proofpoint-GUID: OFzJ3FhbBM8cXVYEk44Abta8sDooEuy7
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d2757 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX3i2MAA5N6/KR
 yCfO6uREXY99u3IULRMrclJYsbpt4H8baeDwE+FfIQWuyDMULP/mfmRhyqXve7pJ045LiW/jUIS
 gT5JsCndiqVx9SG70VbCoN5y6qnGI3Ywg2Q2rxu5YS7x5sedRmKF8KjjbW+XcGnqp0Z4TfJvB1t
 w25FlPUuC1EW292tIlbtPbHpFJm7R/FvdC37yKNA4fhfZbDMzWCvc9+re7hZ2rSFMU+83+HnW/2
 edI9YByMNoidsRRtR2QaWyKh0Ry1+UVKH6xfTRvlar0HPPQTeQKkrqpEk6iCApGUElxf62ZjHR0
 7tElz+GD04HeGjifVEE8+IbJhMdfeQeddKGik1KAvJJMgK/i1Sg3J/PyumUUkm2bcNnh6kdvkd9
 iJg02GJ/u1jp9sYkhE+sAQAfT1i0uviCY7hXzQes6+zm8Xo7dazZGJK/sUXZ/l0EDTiVU2ZmUAM
 tsmKdrKOgLp8DWnBs9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-02 17:59:53, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
