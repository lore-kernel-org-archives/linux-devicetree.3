Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136201;
	b=1w207FqahuMkY2ZIYBIfolMX4F2AwXIePr9GXSzzK99mjoIiiAHsShxzPQ8odsUzwdWa
	 DByDgM5wHbAkp7oJCijn90pSXgxMxgAQipD2aQsSsE4BOsQEx25UmbFtiVCtZxjPtGD1v
	 gqtJ6c1AZmHzRg/tU1AgjTTYCP3pChsKgmwn5I4C14kZbZm/6fSSyKaPkzUW0INR7i7rq
	 cPfjYZQYcE/jluYPQcly6RNz+d6qN5PMKeIkBIzGtH9dxCrg/lzlWEkLKMnCqRaNu19+m
	 JUQQe6RENrUFPzYCpb+Xh2lVfHH0RhRFyOcVMTydkIhUdz8iBCKpUG9iuOK1PYCDP6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
	b=IUZMeCPPNIx+bPogjLZlA9Q8Weh/Ik7yfWpv/szyV1JirIfNt37xo26l+QcTq9IY8FpB
	 RJTym/7lYnBvOwmhP46Vr2Waq9bZU/tEaSP6rfzmRuhE9kjuGCG6gI3uTcjj8iP8VlKev
	 9Xw2ef55c7BTIk3BcFsF5e3c1+lxBu+OJXmLBriigzAkWYI0ZkCIpkY5GWlUXMn143Qbx
	 hghHcJB1XEC50CYflR3jkaIyJsxFtWdaVq45T86W2HA79ALGGP1AtSeu2MZvdp7rdi1Q5
	 UnRbyt6Bizq1+TuI/bW2RokFViG9JzRrG+JSh2oibcMb5skz2t22qr49Z125nhMHGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1252606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1252606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MuM4001258
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:43:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=; b=CQvXiHDYjr51nfGX
	Yc3RICmRQTkVR+F04dLuV9FPbr0FkoZqLIdrWYTbfhKoxCFIXPWs8DF2HWYe9xcI
	fiTbp490RrCXlK6ijLTtX9yY61v727aEFVNKcsnSoB4QoKDq+eiMMV4tcCAKUy9M
	UbBiISrgXoS6OBi99JBZKZldJPyD4T2l7Wa7v8GxJ5EQf7A3MZ4wewlT5LVuz0eB
	oFjrcygjOJpM2nVrBOdP3MD2UTMTQnSSFZjp+JuJPa5ogYBTf6KvE4a8HRn3jUwY
	dv8cX9mghSCmh8usow3RQrh8jYEq9Dfy1lYMIbpxpr7Q1Y0yRo4u1jlSoTDN92A+
	hqdWDw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78ven-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:43:19 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so470132e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136199; x=1796740999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=ex4FdRnocqlLyXlfsmjqIErQGd3swzoc3uvva2zVHTj8wTsJjC1TI5Zgh4tXYB9YpV
         HMvy4nFmZRhh2/NXpGS4MA7IgBsggCPvhh73/aOY5yqoXoLHl1ZIeUMdNXZbv5cpyE1v
         0pOc4SKmEeHKlcetkqoSJ6+atpllsYmfpdZBxOuEx986TwxYqDVRl8EaEFPBa2huiGTS
         taf54xfqVGMf/doglYMAxq03cJMJLWdKb0GeenznHggmu2BKJV1o7RlBKMYHoOxRmuMv
         rBEz5CNXMPl4schSWrI9aVtzThFrUQMF/Cu8AOXl6OGRFn9W8p79ZRknazrY4RB2ilVT
         K/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136199; x=1796740999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=0Cpe/zPBSt48h8oF4CTWFddUM8LE64QPMk6o659Fk38LRn9naoqhYkp1+hz6a6FMzI
         nRkIm7K8kmTkdahojntdMAkbDBIu4dsG/YxDcMTSwL/rz7gntnkq1vNbbWfpTNw6Jt2d
         h2uqi6idcgQ+PmbQlYdEYKs+yIxxeWodv3kJn07LfCcAPWG1IEAzKN6G/KXmHaNFS4TL
         vVIGyM+0L7QHOP0mqshVmF7Dg6unVLEm4PKeWjzkhFhpd8mLSrZQJuwGr6DeNZO2bLHu
         5ZMrP4+lBUnvbvUPIMo8DMfNDVE+4AChzB1lxqPQXOOsDS3GEN0mJmoWOw9H7R6jdgm6
         SiVA==
X-Forwarded-Encrypted: i=1; AL+hErEfALDdTr8HB+KaB2JHi9d47NT0wbrA1BgK63Bc9cbZ+rD6cWQfz11KS1k0vbCzfohvMOBFXgwQ+IEg@vger.kernel.org
X-Gm-Message-State: APuU4Z8ib4DZjp/e0FxS9gJGy92GrmqZme22hUv6eJ3qu2UBaEUo5bLJ
	uX/m1B9BTKuCFo+jSqixure0ORxCBZKtj8nAVUG/ufvDbPeJ2PnSYeFtQzOM+1neLlfmTz8IA32
	nNvG3QeTUUJ25qt3KRcDMpBzPrcgrhbD+uOTgYC2ohRCW+j8n7huYw4fbY7HXrIpN
X-Gm-Gg: AZFdTZf+a6NHgR524+wPqucukLp4e/epnp7Up7hn9E2iM4f/F97PxUrymvxrwpWijld
	DoWJkIMyCmCEB9wzEhaHch1Z+0sUG0ZjQd2lrRJbspbdp2PtSgFXaA+P90czGgZgYb10yzILBoa
	BWHm216Az/mEejvlWA7mYpVgGsKjHavG2VFiniuqo563ska5I2sYeREBcAZOshvzi+Pa0/zwBcC
	V38/Ek2OpjhseqYI3/8WuP+UffE8v+IIGhml7lTWWRDoOnAGR2rH08dZAgheIUU0za2gpNfWVR9
	d7zL77f/bQ4P3Vk9tUN1GJVA71hA49d3pFtS8gn2HiCoBD/fVzkpi/SgjYNVeIda5KlC+Gjjey4
	MisQszvxtDLrQwoxVRmF/11Kgr9gHxEhD+mlr+s52XxA9KRuD1N9crL8SxTETLikQq69Iiw==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964111e0c.0.1796136198707;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964072e0c.0.1796136198222;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710601esm15296537a12.27.2026.12.01.06.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:17 -0800 (PST)
Message-ID: <1ff38370-6788-4c53-aab5-2fbc158b5dfa@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:14 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm64: dts: qcom: x1-asus-zenbook-a14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXzfiqd11HcFNY
 IKRiW3uMi/mfb1YJy7y5hfBBBqjbt6Z+UI4zCCUvTL7Ausl+H8xp4DNQy7ZnYBonRlDlEJqsO86
 aIkeO018Eiu3iY5TzVehnzLy5/8pEN0d9i3enTmVvlraVEqckMajnuxXJq4oIeE0QRjdcvP+9KM
 5KdxZrTMjo9c3hGan74lxgRPmSmsfTOoYf0GRo+6/Acs/Ds/OPUTlAdqFqOHRMNKXjfQX/CwsB+
 FAUvk4EKy/4ZLYZJenx5IEukes+4D21PzJSh1l2DFHopUeui2wvtksEWTzCXwvx1oMvraiFfcD/
 E1rp060UtZg4FWnWRG31cZMWtfxuYJPsqu/yMUqZxz/lrxYy/dO3SjZ9ZDaQrt2mQ7vDFu/ggf8
 G9cdC+0sXGntIDeFltpb+H25tQmzL9vZgj+JFuSJa4yv4iy3bN8992tu/iUP5TOsXULFE6fcjUC
 vvvw8oiMYQp74B3U09g==
X-Proofpoint-ORIG-GUID: wmjW1LJvMBJxGrw0HMU18GrtCB2JfG_p
X-Proofpoint-GUID: wmjW1LJvMBJxGrw0HMU18GrtCB2JfG_p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX2z0h23dboQcf
 Gp3mvFK+lj+Kr4si00dZNGcAqn7L9orgfTTh+F3z4UerV+Xh6XIfDVAw54nipvIjrrpsT32hLY3
 ynCJGdVxp2KwzA3vYAwAExqSeZWpWOM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0edd07 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Z7ZON4zMt815LeeLx4QA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Zenbook A14 enables all three DisplayPort controllers, for its two
> USB-C ports and for the HDMI port behind the PS185HDM bridge, but its
> sound card has no link to them, so a monitor gets no sound. Add a
> playback link from each controller to the audio DSP, as the ThinkPad
> T14s's tree does. The laptop's topology in linux-firmware,
> X1E80100-ASUS-Zenbook-A14-tplg.bin, is built from the T14s's and has
> the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
