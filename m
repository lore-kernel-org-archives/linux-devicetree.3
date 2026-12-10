Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900090;
	b=sGNWeRA3WXkowwtM2ADqogHmUTAwad2aUsIDC1+/WjZvCXZ8lxJZcxNKYImk1TLF8XmS
	 Jv1eRBjfQtHRK78xOG46vf9r7pKDObYqWbP/FmpT5oNdV79zIImdOfjlPfoXSVOKDbGgx
	 NvS/Zwg7OoTlTSoMbWimcak7F6h+b8/Ztp+aVxC9uwBa5YM1dDLyZ9HatHe3L/+MA5Kcc
	 V1UyaPS3gZX5k8VAYScANdCLZEOwXGRkHZyZLUUhUzG1uOz33wECTRLZJ6yu0MLMQklXJ
	 IgdPim6Gl1WIjrw0yBBElgI68ImmTFss6avaspXNU8VPQsSl+4gKX6dlz111xePnSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
	b=CS2yohW9X23/lIuQBibwnrNxJgsQfmtecZyuDNPp1pMtGTpUt7Z+7MrbLVErHz54FpnU
	 jhSTF5th8rZj51dE8rFjIkJsbLWs2dgvTrK30SjQU4hUcYrRbzO0tE3FlUv7c1cXOl0YI
	 J6JUZjrrmqNZiRGx5fDbPuWN7RT+I1WlB8dEuqw56g+fwXKGUkgCRZMyTYKTZ2ubQSWMl
	 YfPHD2lr1GhNp/m693hK8gsoG7U6hN7Piihe5qUH6h3KF7hnHgwnSElGYEvs6nUQqr7+1
	 AKdEHZOhT3tMWQIh37xp70PFjYYX2tCuVInvKkUzad/BZ2m+2wKINH0R+dahuIg6yNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC597606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC597606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA69DKf4013358
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YH118EteJWOvsOuCecCNBDUB
	qor9eo4kZaz+RaRwPqE=; b=Y+qTyH7w3ZOq2et3dZIA26aFzOj6VB0iv7cVTXOZ
	a/tcBSmMpAu7cDK3/RzOOeveYh0kMh8lReAcHw9odTPdRa/ja7F05qEsCIxMN1zq
	d0t+y1oKJ3fPRCCteFb5dBdNRoCqxGBx3+YTMDQhfkFbE9zf/rmZm8b2Rq0aCd1Q
	bJoVlciW+B/xNOghvRZIGCLTy+UDYvDcOfP6sV/BvsqrOsdrwO74MgEPCs3AZS74
	ZU4oTr20asjsf8bY1y4EiF07tcGoAmJA4dEWKd3orWvvA4undK6dTYD4/E5kmff4
	SAbR1M0/IFLh6dCe7jok02kuEqYxOaFafM8XZgHCZ9hmHw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje91f1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c82cf2652dso104564e0c.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900088; x=1797504888; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=I0higBSNsLRg8/bQgSYCv+zPYsF7PdMe8FF2dAnGEdNFTvvEZQ0LV20pzCOdh6DPbn
         kcfpK4CpAwdJ8owbc9jySq0zFQfgiTyJiuPuI7k6NQ7OAVvEtKqtMdi7szSlQH9u7hSF
         MjOeUSdhqxwxKpnd1jRJU3xN+mFtymnMxH2Qk8ti16/P/mGQ/ixkf8AcH3FcWTITt1az
         ILYXyMrh0HsCBxU8BuaV+t7YvXRlbX9UZhbuZuIUHDdGrBLVfm1ki0nuG4zSUJHP0UrH
         qSadv5GUbz/wYn0X57rW9gWZjFLHAJO+L7nfSXFQHFhSBiTs7rZ02FfRWAsK0CZgWf9x
         1cDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900088; x=1797504888;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=c/iFXsBrXsTG0wmtA9LH0+R36oh1rpEsRpoYKZhyF10USd1i4gzxaXg88PZyQ0CbdP
         +QFsU8JY8aa6iwobkvDMlQWUfnYt78RfSf57uEuGFs+eUSNI0+bRrSZ/juTlfGM9d7aY
         BFN94R9UmFhObukZr43I9Ao9EAqLrIEBHVAep5/sAi8lqeIb50Nb4kJ0VjW8533u5jgN
         sKQg7QJC1xEtwWGhwUCP99TA6uiPxQSkSapxUPLkL6074SkOo0qni6jxU254oUhQh+OJ
         5S8Zt+2q7Gy68WY4hytz6CL0Nj6dk0JLDU0YM8FK4qtF6h2wCTWp9auHEj+d71Gl2/p+
         awpA==
X-Forwarded-Encrypted: i=1; AL+hErHvTTClxdwg2vnTiORBcI/Yn5W7aSfPrhOQZY1BhO9Lb7ewo0be5HkTkfu8V3y+IeD+T4ATK5D+V8rD@vger.kernel.org
X-Gm-Message-State: AB4q+uEbs2nmiVzO3gwDofRiEYm0K5RdOhF6YNqfdt8x8Gz5h6Car+oz
	SzQGy5FSifkBdtJ5279HxSZJigwwIYHIYU+1DGnznXAO0EIvqAShHuYs+2jB0idp60Yt46h/TLG
	k+/7Jo7IZKGVv5clhTgukGa2hoD+HPH0CzShNMqVoTTNsMal7DADVzoJ0IgSMHoBL
X-Gm-Gg: AZFdTZeqrlwrVCMgYc7eQObTj0WNqyX/Khns/AY9fhPZTqu+d0JV4+IJjRrX4+McbeP
	s2ywswEOg5+JaFi02dG4GSSo9KgZdilVdzftc+XE1rF9r3pD3yYKc++tUeZeRJ97coR6gLRbndp
	Aui59ztRLC/BY8VLU89zd4L7zT/fyhB0qWCuJfo4iwJ6nwTOaPbq6q1ZbKspqdvzH38zuJUU/Nm
	2GVOuAczG6RQTqZr9ZhzI9EC9DBk0zxXDizuSN7y+CF7gURQknszf9BYM0wtxoNElwIdAC/t5q8
	uueLQcxrN2cFGU+EIcrsJ15WIAWgGNcpWoBicEhr7hCFd/5EdjhB38r/KVd+OYK2tRnCUrD5ndN
	eds4wn1rb1mhL7c1JWftzD/38dFmfVaMPday3vbGziaKv6/rAFDLk0NpV2CpCNw==
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448834137.30.1796900087699;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448820137.30.1796900087070;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm11638490f8f.25.2026.12.10.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
Message-ID: <p5hdkp75ldhw5useapko54bztonehatfe2j3yxccszjh34timi@kurtbrjizsgi>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a84f9 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=zsR1UtM36LJEPeloPK8A:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-ORIG-GUID: gnH2b3eMx8ZSPSxuDClHzjqFdH9XJRxd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX6XI0MQonFB5K
 cb4ohTjg19JRHJvQNap5sAZlyyvdgYVRqLd7uLhliqz7jZcyAdQNrvjGQJDZBtsKODc0YeO9cIz
 L53KP53HnYSd2VYaWuzZ64BxpYY9LQL+I3TnM+vzgUvyE+s4Lp75PphHEOSpBkGXvt2liooXaZt
 rAx8T4UC04nbuUoeTTSzsluKYKzkqW56Jw2NDGU1JzLaZz5BokAJ5v++MDsWefe7allLTsyqzID
 aMyqfdSOalBtLsfL64oQeuvRl/5w2qwxLFYaNwuKF6hgKGlQK8EuaBIiTxm4WEKbjpxdEM/BvjF
 9EhqdfvqyeFCSiZXZM8Xz/p7o7n4LntvroP4Ib7fTGs0g3IaE92RJcls77pBFC8vzTtTpRMmMDX
 XZhr/Uy43jF8CCLPvWn7AfXz0QivTJiHJXTjui5mA8HaZUkKK/N3YFMq56BjbKX76TYYNeowDXJ
 s2zfoWfGGM7ZndSWdlQ==
X-Proofpoint-GUID: gnH2b3eMx8ZSPSxuDClHzjqFdH9XJRxd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7QeO+rxEIh8O
 yF5f7/FcFAw78+sI9q9B6520DcDJK3ZRax8ZjYo+mNTKWrgyc3AUWcaiVd75Or3Iz0gBw45qlZY
 m9wPU8SkJiRH4fyUJdMWzt3i2mFEggM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:12, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
