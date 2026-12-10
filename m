Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911243;
	b=PBkM+Ln3fvXFt9tWXH9egfearRrteywNrD0TEwEujwO6v3ooNU0Gq0Yz30EZYOqx/eIR
	 Gu8cTdSXekaw3P4INLeCSAqPlqdHb38AhcsxABzx3vdyQ52hrkLRDpLqoCHb4HSHnVG+W
	 xaKgM0PxFhozdp7r0nfAIoN8Vvsxz/2IplMPUDBukyPjGBgVmgDVMtlvKqx/1WMzLEmLS
	 lS+cTUx+HrabH16nGcsn6rLwANCRPYKaKZNBUGVuR3Sx0cw2hudkH6vvPTqt+CMvzoq+M
	 s91CoVpQLccbXH+12Jp/FTpcmJuO5uan8kfT6tzn4WD92V5URKZHa32jPpuThsb773A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
	b=wMI67fmm4Xi36LlKfboQwx93Tqey4v+BM3UwdRMhmBvMXydb1gH8LNJENTZe7ssaRM3D
	 iWUltS9+O7hfWDFpKJZ83BBXpe/3rPQ/CtwYX90IxeSF1wm2hO9aKmw8bNCpgjWL8SROn
	 gcX6v6HJg3+OxeW2/+wGYOzTmXn0pJkzIpRi+LbJS7p1K+XW1T13/O/ANZxvJC1Q7vXpH
	 LZ5FGKLkE4TK0Fb6ANzRz8W4cK2JXBxAlg0hIkiOw7WWPgSdDnvk03B/EhQa7f+Jrpgej
	 Y/y9kK4cYz2xlID1M498Z4Ac7FT1deMH8jklCSHx1stGm5oijkod7PDgkZQmPYCkQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSBNfszE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hopqkUL+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61BA606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSBNfszE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hopqkUL+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAR3A32396738
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=; b=pSBNfszEwD2ilqjl
	Gmh2Q6VUz2whcc1+E15d3SG/8vNlEtt1sqUxzmsiDLrM6qhbHCx4K6bx82cW908m
	CYrs3qdoELCmohkqfNDkM4Rx292fIPHpSbkVHSVOEF9khlwS73UPZdY7sgcrZN3h
	0bAkxhseoLey6XXtzy2Rla1dMp4cz037BtcQMiRcBOp4YDs9Y+z+Wla/Bl8Y66ks
	cy0lBgbTL/mUwlU6ueFTeG0DP/0RShUUJdTSOIfZ7/Q6WftYWI4d9dLpvTUVwEU+
	olkEatPTCVXxZ3ODNizd+OFrkstAaNOTd9ER0Ro6JbWzpApeY9TG4XoD1l/k9x3X
	pcU8XQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9ytq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:38 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso163426e0c.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911238; x=1797516038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
        b=hopqkUL+VrWbe8aIctegXc12k/abC4Zwv7FEeWVMaLBQ4sr4MuAvSgUh8ij3T1rej7
         Zeqk5mrdCfyLI97TaQ5Wg6h9VMHMPKSN6RpMNniY9qC20ak+RWO2huBjyUjioHaGTvP7
         ob56pHXYnFo1s/QrrrN12JYSv1/kfzTlOnfri1VEoG+zLUUOzGvqExLdckKfx06Pr/Cj
         BtUOYECmChCg43peKFiYj2juX99siQe8hZjICy6VrUgh+caGm+Oi5nytfHn1mQawEKmq
         90orc4p+AYUFMq9wtTjbrKsXxQSVrREQIgs+B7jeuVPqmG9F0zyp0VHGqI1QplFN/J6U
         GEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911238; x=1797516038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
        b=rX2BtOXTwYWf/9SgbX942sxdzIq/CgApdfW6ZZnfXmHLYVbr4K+J4xNgEH1hXwEKLq
         gWsA7aMcoBY66y8b049kkd7FtffQVSXkE36dLs+6chSj9lY/xE195oy7lYotgoYYTvp8
         yST3MHdqKN+8MLTHq8bpr6mYgYshe7ZxrL0UpjhI63KwLVQ05JfjOuczIi6WRKkO4iSb
         6aFGz0xymezz+thWsnZV58ju7jWMa1vHME8vjMS0ODD5eY0TPfwR5ID7eEJ9zcp2NmcD
         aL3dpzVwn6sTIT1DK37bsOtUIXRGeafn3dfZ4ZaP+3wMRpA5Orn8+4ipsfwOoWq43x+9
         /Qtw==
X-Forwarded-Encrypted: i=1; AL+hErGjJiTfwC6o06KUK+60e/oavPVuxHTgFY3jcNCuRUaTat2Y03SCOLIowUXI5XjvAL7hbCvfKrQz2NkZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFs6WkJkdbe5OHP/uaVW7N/uNRbw7QN3nRFXDKyTVFZZab8g67f
	IkE7UqeJ4mikOyXjOye8JjdJJpRVwTGhcFTsYrVME0MPxPC1s6DvlcXH1Ut6oJWwxmni0zmYq+u
	0X5BwLRBRNV/+4SBY5wO6C3XJQ05V84LDdxwpGR3g3UMRr+mz3G7L5tFVogXjTzjX
X-Gm-Gg: AZFdTZesaLxc5uiBGhLx937jlaOg8I8OxGFcalcrlHKaO7nmrOqyA/sEz5xJB5R+//7
	tbfzHOpZrTvRq4lnsSfEWbiLRK1iNQr6ImARo+QZo79S0er/4piaQc2bZmCSs+//UE3JL1V7iyj
	Tv3k4D6yNw2j2E/HLvX9HjMMthujaPy4eYTfsVQukPkFz//dVOTrNyjVLk+NlmGBTYnpxa2aQZd
	ypYYYw+eIudVOTp6aPqCyS4b46fAghXaULP9bbXUAKPF4uDxQooXGyF5BuhVyaj5IrFPPJ6mp21
	yZlx/ClJe/nT/NlQ1bgaPkfGFDJx5dvmCKO8hBpIhCSft57OYJ7PmqrXKNkXjEmr6AxW+G2R+T3
	+tWOBHxS/tD8YwyhOJhr2G9scJcJCY2q2vPyjp0jwne1T0lVsCaih8EcvMDe0FYhe2V4Rhkk=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3306307e0c.2.1796911237573;
        Thu, 10 Dec 2026 06:00:37 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3306264e0c.2.1796911236875;
        Thu, 10 Dec 2026 06:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:00:35 -0800 (PST)
Message-ID: <76d982c2-f507-4452-a868-ca2f916aa8a8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:31 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX/fZnIt2pGeOW
 XtOqxxHEpvob58mASLNrj9pKlXRfE+3DWk4nH7JfubTxpteUUwASoN8THd8/RKUuMG8xHrdP9We
 BYSju7F4wtzbKeGM52HfUdy75ZQtXX0tkRUjZ6ArvnXsEcHo2p0eHYpjonRlC8yRZjVa4bRu07E
 cOsupvMGzzY6jRqNFyF+Ha16FO6z1k6vJP5afWwOK4iI0afozuJd2mfQ1ebFKYVbcLGGtPXU941
 SjoZs7kwU2Bmco5oJepKPDewN7mV7K1QA6tJEBy+cOPb29HGLg1i4YDrFOyhTwNTFxR10ufTdck
 jOMW7+hapQdgRmg1mHnCOTsvZZ4Inq07rVfEFOs9XlvLgwGbQobmMgXp6URNrp+nrVeU+5GW5kq
 P00KqJBisoPfJpd5gsbDbVI0Yu9OH4F6Xfx3tca/CCO82N8FqQ5nI1h/DLkBlF5E5772e7AAwjo
 N3vlfrPUD1xhPkf8brg==
X-Proofpoint-ORIG-GUID: --Z-OSGISNd9sv2v1Pdz8KdjSkQgyyYD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX268kF3T905k/
 IzF7GPc6t2c+zDSlG3d8aiIGD1pRfksppguL0uhKzcN8Ce40razi8M5N/cfuI8AMzbEMK2wUES9
 IVoAH9N2tehDCSdCJSzsERI5IfZf5lk=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ab086 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0eFkyRcT3oXonzHOjwQA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: --Z-OSGISNd9sv2v1Pdz8KdjSkQgyyYD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> This depends on the fastrpc driver placing SDM845 SLPI session buffers
> in their session ID window.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
