Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251705;
	b=MoUjSwtQrOSMSHRm0a99phXtu3rA+vi8+pnXfB+TqhEKBk5lKAdvHxgp0z6vcPSbDIS1
	 5jjy+4KZPpovJHk6i2MLorTY0kzwkDK8LwR4Chvu4VFg+wWzV8ToPLBCSi6kEOMrhO535
	 RQq4HBbG5UwTvnx+78+8ad8w8Sj4ahETOzIdE/YArUIwycHtAJTF0RoJfVxOJhAOel2GC
	 IS1BxRQ7Rx3eoz558WQLPvOzkcTw8TgulNM70qzl6TmCaQQVzasR/8eYOsEsa3kn+8uSn
	 xBkM66iIklfC5PNr5L9Jgkl5KQEQKFk/jnuvm1s66W7/2ShotK9pkY85L6vy6SIUmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
	b=dJaCCSiUI5lkI0BOSyQZ+dG7y8OM8+63061d3BNogrZ9zk8I6F7NKV7KK2DID+3Bna+J
	 DYnbC5mq0KG9Xc85VlR30eUfLFuHYaa2H1Wz7+r44/GJMuuAkUafhZZ28O6XcW3fxkiH+
	 Ez08a9tmXUgPfax6afVcbzXl1rlvM37b0y+TGBhrHZuUBU6pRKtB4dvzdju7QdYAr2kQ7
	 MuTzXwDtiU7+mk4eKlucHJC834F6P4xE9z91oEvIXJCBs1YMWCX+eDpeKe7wueYSJKH7Y
	 syoV5NGNUVUT2W9wxuZ/9mU84VTPJuczOlUHfPGA1mvoKsC+Z6Lsm139BZLiHIHUDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfyRmfdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbkgxZqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969EC606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfyRmfdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbkgxZqk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXJQ1966677
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mMu4bPBR/pmD5kyg4ZIct1uZ
	jRN7oEB6ERCl0qZIcxs=; b=TfyRmfdPnU0IyAR+yieggUMqAnKa5B3Mb/LYU3y6
	uzWbyOloDJZ5nz0fLMrBWjOL/sgRlTBplxcIhlIEMiWMUd7d2l5ZImjh4az8Gc0L
	yi1F2Bzppz0AeaC10yacRe85lwySqXJYd1H2nT3s9bEbJYuQkJG8wZEFJgiWdoDx
	Di4JmXFho63oH8TQMItrsf/zHAD/vSdUeZelEEi6xNDtAGr48k+IKBaj7tFKiWh1
	gmHsflVtJIB+90sZWlcrt/u7NfDw+laC0RW56Wo6aiGlI9qsCwV3SspZvP8Npqm1
	ta2gUX7sRkEDCAAWRzIsb99ctXOxav3AqqLikaQa95l95A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8q9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eae7c48b3so28238971cf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251702; x=1797856502; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
        b=jbkgxZqksRxmCagUazx6xkztP5a9VlREiPxru2zeNo6Q8B04LhbNfnBgUYLsSfWaXz
         gtqWTwPBBZ/uwQg/muJBvrHe2kii4MOu3nHnPujxHf03d3/cg6ejJhcCB8i9uEuebb9X
         LJrVW13ZYBgoLtu8zTR1fFSSSA9FSH+eFrtwjnfvBLrW1lUpgj3sLmVG/6eyN7auC7QC
         EAmk5Z17joqrvYU0HFEqWS0ofho55953ovNcFhOvq888twLILlzK9iSUJgYfFtpfSx/Y
         NszCapajW/IT67cGQOFPDUO6y3hRUdtCXdnRy8LqM0YL5I7gEb/sXNTn5BXpC6yRAoTi
         M8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251702; x=1797856502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMu4bPBR/pmD5kyg4ZIct1uZjRN7oEB6ERCl0qZIcxs=;
        b=O+h0Hh9Y0l22+7UPwrnMHTHmJgk+10p9QWBHMh5si1sAHFYR+VfyexXsYM18sBDLcV
         fW/cvY2Pf2iX3bPHDLgWW1p+zsOLMJhz2+imcMrWmtrfm2BmStJPQs8QI6Y/DQ2Gd6w7
         5A7IKi6Vl9e0Lv9cYCguHjUvh04GDh5Po/uksD7+qwC9oETwP+6vGXhtBSlCQgxPCOqv
         PbjeYtQEWJPu2ZueGbINBkCUFTd4oQ2ksK184s9smqdCNr17hOzE+QBONNXuq/zxBMZK
         Li4cnXu1qRLyDkUoXCKNKm+jbRN287iS/MIXOfYcnYSSUIj7t9hQrqbs0lG9IYbGqsM9
         PaFw==
X-Forwarded-Encrypted: i=1; AL+hErE6LZ1tFCvwWlCKxkdloSul2/UZPGk270hqrBkatVsqElxpZTuU6ylNNKUHJTD+SCfQJjZJQA2sw4lS@vger.kernel.org
X-Gm-Message-State: APuU4Z/+3GY3x4U7JAFWz3bVe7YCvdg3NzOHTf2RGqk/tQVCSrEPktxp
	0p7+OCKZHNF1d0SOhPHGq0ihZ4w2MgkVm6grFQMrWZhahVm+pKXLLGHVDu1L9EcvP2UDGRb72Sz
	5UWn3WOFwCYLLIDcGixeTJ8A8idZtW/8JFYWWU0DUjQB7Iy+glvLj7ZyrR5RC8gFf9uCYtYTp
X-Gm-Gg: AZFdTZeCwf+RUPzKJJ2qGtfeJe4N0EMJK4v94wR9/IKPqNeuik9lYpPpJ+KBLqv3JAH
	t/GhoXokvr6WdMTUmQkS8HqLybnPraS+HwWi9ceVmcPir0OknagLoqNBGZGHbWVUNd9CPqjP5qC
	Vp6ieME+6+OxqExum+GZjRSJ9GlWVV+CFhLjQDZ/zR5Ly/z1w6Pg40xfDWwhL6GE/r1XCTNKqpg
	R7ANiwRgcQHd+7TJL1WSvlMrB0XciUqzHsVVsrfTnvrmIGDV2rtykj6sCR4/alDyCfxeO0SwSvg
	N3R3/tJmGCPIurzc1QCX6B6vHrCRsvAuoHlv/hPvHRNLfXWpi1i0ajGu8Qx2AXYQ6KKQ2sV756T
	IB/DfA1BC+a0S72Y4Z6qed/loolvOfdOMHxGd+u0jawS7ROpxFjYRcicK3Ue3Yb+n/Nqvpiz4zQ
	==
X-Received: by 2002:a05:622a:34e:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-55eab4ce328mr121372121cf.8.1797251701722;
        Mon, 14 Dec 2026 04:35:01 -0800 (PST)
X-Received: by 2002:a05:622a:34e:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-55eab4ce328mr121371611cf.8.1797251701115;
        Mon, 14 Dec 2026 04:35:01 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm170193025e9.3.2026.12.14.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:00 -0800 (PST)
Date: Mon, 14 Dec 2026 14:34:58 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb
 nodes for cdsp
Message-ID: <osczh57rcew63micc6yyrt3qt753bjv4efr62sf3xxcdn2v6vy@wf5jwnlepuce>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfXxZpKx4m7OMnm
 DwXfsCdYtL7yKVzz3KS5RgJ2jZ49RVYhHLMR8r4lhE586zBGE3PascyFgZDt1p1pT6W9FHuZZTM
 7CcVTU1dhho1ywTUZPUSpDFk4IT07Y1e5/bHz81K0YYxThMH4vKFn5eoKaz1f/BFj88AT15458d
 zMO3aX2iqAZL5KUvDEeb9pnsYf6/Cz4DPsNWB0d3LiLafqH/otkvt3DgZasMgRRZEpVoXTjGMRn
 +dAonjdJjGWUKxN013v8OnpE3GY10Ykqn6T6vPt8rNPjm1ZmNF5aUKHy3AFS7XHMnFttbuYOZUf
 LZA2hUsIsD7X6ZayPYrAgGLwk059uyyjkl+V1dCtyW/ivWJXFFpopk570wX8Eru/xSW5ZbN4tCU
 G0SH7k78ki+CH6PkENv3+X8i+5W7mFypKtYqUNSF9VNg0v7fduYJ8y6uNcr4OT0Z/3nYD6y9vIi
 Ki4eySPvxbwT5l0Su1g==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe277 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ElUkNBwdA5l1zHgjEKAA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: kLuz8pIx6z56r_55htomEpBO9YeBEl_G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX7RBqtmUO7xKB
 leEr7qYGrJ0SZcQ7hNW69PDR+1l1L0klG5rb26ewKjlVFNmGpXMBqjOXUVlruWXBZ2b7HTrL32K
 nM/duezb6AUwh7muQ58e6mkgwLf+obA=
X-Proofpoint-GUID: kLuz8pIx6z56r_55htomEpBO9YeBEl_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140049

On 26-12-13 15:54:28, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
> 1 to 8 are application streams, 9 is content protection, 0xa does not
> exist, and 0xb to 0xf are protected application streams owned by HLOS.
> 
> The cdsp fastrpc node instead describes compute-cb@9 with stream ID
> 0x318b, a duplicate of the next node's, and compute-cb@10 to
> compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
> 0x318f, so each session SID is off by one from its context bank.
> 
> On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
> sessions held open, to move it up through the context banks, shows the
> breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
> IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
> stream IDs 0x31ab and 0x31ae, following their reg values rather than
> their iommus, and crash the CDSP:
> 
>   arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
>   qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
>   remoteproc remoteproc1: crash detected in cdsp: type fatal error
> 
> Remove compute-cb@9, as the content protection context bank is not for
> HLOS use, and fix the reg values of the remaining nodes to match their
> context banks 0xb to 0xf, renaming the nodes accordingly. With this
> change, the same test passes on context banks 4 to 8 and 0xb to 0xf
> without SMMU faults or CDSP crashes.
> 
> Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
