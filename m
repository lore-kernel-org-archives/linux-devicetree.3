Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252053;
	b=XBJnjZGcVCxJK4k7JtQScNf/jZyb0GMvcKZRaisueQiVLQ/DVllLak6Ho/LbIQmZZfuA
	 mZl84/e4GFxAz8s0Yhn3A+iMhjq6SMePih3qcADCD5xSbrGMPwLF7+qCHdyA8vGwLdxgo
	 7JsNiIr/h+kFvhBSvO1Pk/b2bUvgrUetf73TCqEZFtf0lPsv2z24EbTuCKastdcdktBkl
	 rSov0iZkZt77K15e81yUg9eQUzOL/QTtLrlzRLqq9EOC/niChifPEh787gEZXgDBbRPXq
	 vZ+Spep/jVtbNjwAV36kzOI3ZziSMNgx942xZ8mYY38a0f/9PXywZ9SSZFEdjJO6cMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
	b=moiAUkXR1BJ/mzvUwxajpU296tjLVOumOPruZ3vwxTbt+3afn+dDhFfITMpMnIvDJVxW
	 p+lVl5Tshgrm54y3NTN7Ia8XhnoTvK6RNbUAmHf1AIbio+CzhPafl4l5Sz6rtHYejiUUf
	 P+6qvyYOz74LKnLaPuAaXJixvki6SoVnNFtZs4rcFADS+AFofULlvuokr148CYiLK+xol
	 lF2PGOn8OdR8JQvcuzk+wZAKIgvj/cPFB2hrNnK+qZ4dPIDS1R5tuJdhr5hmHqbVcOXQM
	 J+pX94fi4v6tP/9W8Msydl0HaLo2wjQ9lRerT4Dx7UapEW8+WwjnZDHljT0qucgBvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgPn68PB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBF9606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgPn68PB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJtX3307645
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2cIKu2w8otl3iIvpWlBHpbN4
	c4fwTDRkzOoz8wtCzGo=; b=W6YyFUA4sk6mtEotTex8vDZoYRxXQDdIhHCyzz0z
	OzOQ0qra7GMYBnVsWltJYsp5uJWLq/HqRoirAzwLCMxnBBLPxKIAvEzCXjWxhk16
	nT21FYgl2IDIlSJsLpG7lGAt9LqZHT87ywtgdURf4/FWrhrgrEy7oGxugK/Vac90
	/vWpMq0onvpYX785icOvbz/hUSpGzLzWYuhGsurU50yw9Hm5eQH9xwA93+grNO3j
	etCs+nr0ro9IZxEh4Zv0ZdZRQKxyVMK/8fDWSP5xOFG/ntwrtazPz8HCFFuEtF4e
	NZyiGT0HjhvDqIs6ftyYR1h2gSmjuvys0jG8KKdDZ3UAKw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98tp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so101160331cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252052; x=1797856852; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=ZgPn68PB6u4T9NDY3kW58HFDosP/Es2lzEKD5e92pMdZVQJwh5Qo6YVym9eFjvWOpx
         JN5fGqwoXPKkGJDMXw2wouZYy5CRiGufceBCJqaxyd4LQF7jkGEB4p6dgzGVvjPf/VAM
         6EoczzoWVFNkyUgf9MDqxJfCnuADEm22ZoVjc7nGAalnRwmWC+fv/fApyCrq3ZeWnyEQ
         srr707ZmMoaK3ixOvFlDjsxPTrRmMI4boDXxGg2smPlgHofCSy0wFjQzWmuY+xKqzhRa
         bKNM7l6eIC9T/1Rd+1QzxN0RP0BRCUj729kepoZ2VubwPaXJPSgLnu/NgOl2N9mCBcVm
         rRbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252052; x=1797856852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=XHO/Co0E+RbQfDoiS/bkRqZ2A6NmaSYzblwNYIMcjauezbcqeZQHOsunxaP9/aKNpw
         5tByx59gQiyr2GGHdD62B6IzylzArqi/qOyoRURGDVU0GtX/QUldqV1t30hTK4ipd/Tp
         HLN28wmV2jThgAMBO78va5ss9j7ChF7WJ1WHch6+wpqHkueLlpGeN3Hkknv+SGe5Fxu8
         6chhCEjKkwed5gfkHUG1auoueazqJHCiqWEwirBeqkvtn2IdrMepBnRVz1tzHYT4wygu
         R3Oscbj58pmvOiQT76qqgAkQd9na88Dn7N8p947vVQtrXkysmmkIUwci27QLGL8GCqYX
         8c2A==
X-Forwarded-Encrypted: i=1; AL+hErH8rmX/fDTo3q1EBjYCerYJ5wpqxQuD9CNpiMkL9r3V3rwk3IRx9vYH/T05BYz8/wN0Vo/V5ko+pQPE@vger.kernel.org
X-Gm-Message-State: APuU4Z8vmt/SOj9CaVD9liKmrcq2fQqUlqgTZktTw/txbV9NXtLMf1hW
	yrVyX8VUww0EvAaZOs72f0THIOuERNaKo7kk3N8sTNrNeEq1z0Fkn2pXDMpOosKa6JBmiI3dLZ9
	AatZ0e3UGLlLXPx2SP2gj/kOC28l/be4NXzJrPsuElzsANrubpCyTJiAahXC7CXgm
X-Gm-Gg: AZFdTZfedbDagHW8RvTNxdi5uKOBoyXfXkIvgSXANmCQG1K/BQBEMJl/Ui4KnF2ro3V
	arQQMj8H3P3VJFd40FgqOUDI+z4KiOFDTNGpPTZeiBF2cZKqax4clgNTo38NPzG2zlP6lor0Gho
	wig2QHAgh0x8VFO+hSaWe/Kg8rDp5xrqXKzhjLXzRx+SxQBTXrxWNuVapMm9x10OfItbzV+ny+H
	U7JnB/Y8973FaUXV+9MqB67DUBFMbvOMfGe1UK6ccWbPrFPKhDcUavf5uH4gzVlte+Q3ldloM7G
	S+izqo8JO1RG4D+fwJ9SxAI3H0HE7zPIaDuXRO/oHmB90pD0RpHmv92gE/QCtVw0WnBpG04ZLi1
	wgJrKrVmP/xRZTzE8uLLEeb7dBTgol4GzDWZA9VjlsggAC7AK07gtC9mPp1oQA6ifEIIbHEs+1Q
	==
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434491cf.73.1797252051339;
        Mon, 14 Dec 2026 04:40:51 -0800 (PST)
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434001cf.73.1797252050625;
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181af6csm168294066b.85.2026.12.14.04.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Date: Mon, 14 Dec 2026 14:40:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to
 charger
Message-ID: <v7xcnji4aimatnvfdv4hjtvrpbjtpn7az322af3j53rhmfohxl@wbhczixuj5qs>
References: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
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
In-Reply-To: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe3d4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=h__SCRM5TUCB95uG5kMA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: LBiLwnNPfznNg6UAvWuoD_CPZdHX1R4r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9oCdtL+QZKLz
 3mSGYWm8Cj4qaWEomNdIyOfBJubAr733aafT5fbf8vQdAQns6+VbbSZsnRES6NrThmgn7+7/OAu
 QVKWek0ZCVYV7aD0WZjv0IXVVqP3M9juTBI+Si3WJKLQ5xV6lZqdw9BPvuzRNl84vTOSsgXLwuG
 Q6qm1ouZ5HEk31DF4vdASiMgzdNV4b1kT3ZmCPyRdJxljI2CRsr5D6NM/aOScWV8WVpwp+7Y1xG
 5R15Lmrxe4pnNbbyeziG6wZuaUGa37/BVfJj9ZfTCHxIUj38WrwNSD8Hv/vdOKR22egFO6b+Zqg
 iyVwZl+TKVMd9ibmvwwwWLMuyQc4UvPTMJvzT5pX/Yovfng31pkRpVaXuRKEnHlPQ/beowvGMuh
 x3yqxan1cDrCYO8YluRHdHp/LRKu+W+EqFhAMUCkVHpmIMujsDaWI88c6G0AMm9Pgnf89pir18o
 xWdL298aDCfO5FvD6NA==
X-Proofpoint-ORIG-GUID: LBiLwnNPfznNg6UAvWuoD_CPZdHX1R4r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9W3CHJ1QV5yK
 aQp7UClsJC014F33pXtWmkahHmydIS16s62cBFLwBykPKlyjsdL7j4R8EO84NrgkN/ZpG4PYuNW
 IwxHX7tOtw6rl7aONCht1zVefP7jOQk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-12 23:43:16, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Reference charger on the bq27441 fuel gauge node so OnePlus 6 / 6T
> receive external power change notifications from the charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
