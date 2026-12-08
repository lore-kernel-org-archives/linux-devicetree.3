Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760547;
	b=C+k/ZLfohs0c6emJVDehBrjjbeAdrT96EtHGlEggpUuaOAMYmff0+0C+WeNF0L8uKAiR
	 zf/pidu+fCyIlxIdzFdZPLcWOe+pQRq2axSkxyoDbiUAkGwZbdhNxSBUMOvynsbyDEAI5
	 JEzr7jPbydqEXd/RrjheX+ghu3Qz8tJTRbHBnwyZIXt9qbHv14jyAnElzk9MrFtBUy9aM
	 UjUQcbmnnEv+y2hDwg31uNHVRdg1lxUszLcRPiJlyx4l9IxVkv+Cup9GL4eKymvDiclMn
	 d6K4Gcwv2gI11BAW6J49zpMhtp8oiV29GcTYIOk/PtahlBKD6raUr+CEgW0UJUX+Juw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
	b=tXQnELYJWQ68ceeVkxbBZSojhP+wknaBeItW0S0+QaDvfajVDw0HqeSOVyFuLOojKn7I
	 jGu3dAmdC9RzANiLCkiroDRayakv1VW7LXh/+aWcph9SUWHMU08hbuU0Q3ez0WKpglB5j
	 8+uqE9rQ7iNSB1SGmHx8D2UeNG96ZlXRVXSGMj4SWtjAISxBmJOIUKzIxc+Tb/a7Hfy5+
	 bn8XFqw0PYuLFEjxh1zw25JQ4UbWQ2EAQq0/fVtDqBJOKsMBIsJgfAajFDrMeT0INlYVb
	 Jd3e5MH2PBzovMDNJYva3km84hm5T32rg8hw5HqzD32r2LXYjy2kWWd7EQmWjDUsG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Is287UKL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h9Mnx/b+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F35B606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F35B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Is287UKL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9Mnx/b+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8JrCnf3647497
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 20:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IVkK/oBvmh6
	wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=; b=Is287UKLe57oiNqd6CeovTpCmFp
	1f+tzzW5apcIVADkZNKOHVCS08V0d7CmeH+7QwLQjI2FXCg2Jdqqzqhq+K36eOve
	wRpdhgPtl6GqPR4aOS6yoKlvaPXinQwPkmdugcrGPRyklIrf/xKXodOHDWyFuuqN
	VpO/L8bCjt3zpgO+r8tb2nnKCwl/TcMsLvvDOjXmbqWr1FOJ5hicHYuBMLJqU8wL
	+CQmxqqHwLwjRjvG+BAd0N3be1ZQBDu9YiEQeXJm9eJjjh9yL8mwX1o+odPBFSqU
	dx7IPxFGJzCGUWluXoJg8f0ydA11md2vrtllq8hOUFnrskVy4tAW4H583Gw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres824y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 20:09:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so410a91.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 12:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760546; x=1797365346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=h9Mnx/b+kFJqZMb4tGl5tq0pgPOE2gguYLhHeHMub84oxuspwPW2wojlLNWycb9vz1
         0uggyvtXIEctECu9ppGyDZI2jOCEBewTaupWfzuB3cC2QZSpie+Ot13igSkFR8mQ4BO9
         i83iO0ccvg4iBcOrOJJV/Rs4OZUHURPuQ7Pg2RHd8P3pKvdqosQaZe840jLMvaLYz9NP
         NSjvgS19ymiNvkWyp6h/X4HjhzEiap0TVtSE1JURKT4JV76Y7vZsbVJWT5AjD60pm9v8
         AWayCwcyxMuOATZ/NVrwra3iuGeLGwJzAO4WoT/oSiWPV0x2NaF0d6AS1eXlPEy8Fngk
         QOYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760546; x=1797365346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=bC3dG4RI5B/L1lK0YBOOmMY9Y1/YHoAO0I5GH3hMRJDifBpEjgvw8k4RKLcQifmgVe
         tiUTtBb8NaWw9yjfz4BugEg5ayJ5MTR3k2GX1+CBvgg5bbAsT/5OIZRhaeX0oc1njKcX
         A76/6VsVpjnWdT4UdLsQYIjAq/5cF5tRZEihxtyHnfBtBuNc2phJ/usNSAfg/UzhR/zH
         qsWwGvlSotBJfsJDOh5nn9IHtISV+TeCecENp1sRHcOpHvdnKxf5wMpwLur8stu/dOOp
         LVu++p3KIVo9hO6M3gxsENFuRC5DuZxV+O+KttbZCcKzvJmdUYKhrRzAuZhGJpXomYzV
         qLnw==
X-Forwarded-Encrypted: i=1; AL+hErE1qH6HAjm46o/KRKOOGqtcMsm1ALtH43MbfaZ2zc/5S5tubfSXmIx5MLTAAdv6fQa41ExKIW4tDz/S@vger.kernel.org
X-Gm-Message-State: AB4q+uEYINN/JGGIUBlOdoBDhwPM9HPYJpDHgZu8f4sV3GnS6h73FH8A
	E6wa/UQ/HXhv1Jr4mhKRKQXZ9XzyYHnMlHjwrPZ3O/U3CBZf04T+Xm6buogCu+u/NoJkMWi1oFb
	5sAbtKKfHx52CYpOOy7qgeti6i6pJJPp1M8CXmQ8PA9RNusGjhai+T4SwxcAQBUXW
X-Gm-Gg: AZFdTZfeo1a6jQD0B/y7Ff7wP+fE8A34QlntVwImpqJd0I9R2xSubK9GdYPmZtGdteY
	SuJRQLaOu/vyu6rXR/nVpdoXfLtu8l5VX3/CFsXlgHOZL/Ou75oEpuD7pdZEFsX6CY+r7HWQBG2
	Dtts6kXlYEYKNa3+e5G5VkpXTBTpyvcwDNwszLt+v/90XLHtvvgRzoOiMy9W/d3+Uad6m2VkNf1
	rGzKNZq/B+0VXQSGakVmU9qAVFvvUVXWN99/505XWaueBqinNoybL4N2w/ZJ5miTYDfW9ROiUrr
	m988cUTTLPxPuzx3SSKNLSjTGlW74nd2ui23Y3drtbv1hqgGltWSff13FbEJucR6FSSvEM3VOkU
	VWDAhxI0Z2o1mtTQIAfc6yA8QKfrHkLSnnTrXOVC4be6EbrzcrcBiLFaEUYFAvS+WaRADpUjDQY
	3b+P1J01/1ZeftadRhQoA3SwnxEpVlXa4kG7CYRwN5F8F+NUbk8lAfDXT7
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684132a91.65.1796760545912;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684101a91.65.1796760545402;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm5773890a91.14.2026.12.08.12.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  9 Dec 2026 01:38:58 +0530
Message-ID: <20261208200858.938271-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630530189.127483.6907180105246851634.b4-reply@b4>
References: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com> <179630530189.127483.6907180105246851634.b4-reply@b4>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX9boE2Ixq9w2w
 LvUnFgmbX5agenrTAuJ45vj7eHA+AH3nvUozg/wdJjJLX1IWl+659YATDDppH0pxzBWtw55GqGL
 D60JHDsF0oAGk8AhY0ESE8akfxUoR38=
X-Proofpoint-ORIG-GUID: h_-Ij_Uosb8El5GC0DWoXP5Kq4gE4p_2
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1863e2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX+F1HBvjbAGCG
 Ai8PZLkzyEJ0sJigurX7cXPVEzahGMFvr2cBbH4GALceZtvdEa1wc5gehaUfqdGCzS3PwybfSlk
 BiOOvB/MX8MwStyFa43P8an2KKxarnAyBJ7eEQBBOXBbfDGCsVIZWdvIcr2C/krfOeZRuyAJKFw
 w013Hz/QhjeDaJ8cKADNNP6GEC1vcbEtR8sEPaV4Dg2dANxtsn7OL0o6KVhZp5VyU8uufgyLPWz
 vBDB/dYdx6PWs/j17xVhSwjsNaCyA9uXY1c2Fh6jJatzKpmOjkpAbapRMj+V1OdujkCuytuWxKj
 WUuPN6mdknhuI4G9tFUNc3wcRsNQn6ROWBx8rWR89iBb4rrGR9gVx4kPJ+l8e3FtxfltrR/OWsw
 nQiog4llqvFBhJMcoMN67Kzo8AxN2PYaAWf9hDUjMnxUbGGeBEAZDjsQHBuizJYHxVvdHZu1BUH
 YidxoMRMM2vn5bX3eKg==
X-Proofpoint-GUID: h_-Ij_Uosb8El5GC0DWoXP5Kq4gE4p_2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080073

On Thu, Dec 03, 2026 at 02:41:41PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 18:09 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Please slow down and get at least one thing right...

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
