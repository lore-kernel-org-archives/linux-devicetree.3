Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951440;
	b=vQFvAFCFIHsp5ySryozn+wCDZXFNQspaZZY4Mm8128bT9UXaWWm8oWNJHal/P8a+8XSd
	 D2JxFKixPnjK1QrC2idGg/uFFDI0q/NFI/XYMJE1/+i1Y7mtysRonrcPDYcyXttA63qOl
	 ZeN4ixiqqtFenz1OAHJ9MiKMIjm92AZ2QZfWJnowmzJqIOY9k1hEN2NF1ih5sJIueL6Xe
	 Rgi2hwc/iQlWxU0KManIh/e5ZggFAVnq0L30KWB0OxCkhzUdD79n50RomScx9LQ0iQ4fc
	 cgP/StA4EGmCUBBdu3VRZojWqJJzA/TS+mKwPiCfg0n/VQ1/tzb2sTYtUxb9a1pFtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
	b=eYoRK7bPbdw5a7Do9A1ZujwZ3PyHUSK07b+C4WmWTFwY12AP+hxhoCuotLwtzZFcU1E6
	 NuGD8OduNz3Xj6Pz0mmKlnhxKhpR5ypk4BFhOYIb+drzJw7XZToISwZHK3wx0sU3DyfDJ
	 fbVdgbPUtrA/Grfm2a/KnbZ+YA+qUoRbVgPBoMmce6XhJ8/XwzPhHirZlvRi3aCGTGyXN
	 M0tdhX0yZ6VGe0AZWMTZJP+Nhp2gj4gTZTufDUzNWS4LVrgk8UUsxq9Sf8jnuNnxx+SyR
	 hPGRvOwPFzWS8OKtHGSJmvKa2zJgjzrAeE5wKRNEi7qRjpRlQLjpQPid9vxxMalKujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0n1EvBS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUlw7DC8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C23606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0n1EvBS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUlw7DC8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELXox465037
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:57:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TUABZ3zRSgdDxPuzUMqbNdxZ
	vbwE3oZzk6jiyRcsWo4=; b=B0n1EvBSaVzLB/JORwOQd+DvoXQvi4lvhVLZxxwR
	u4mYkKhOYQ9UoYwumCGselLpgMijaC/cZ3hWejQHm6vFceeXNCc0P4ttN4hrqaeK
	Obkf9xIncIIZNmdXaftieHpJI3gagmMqr4SPFU3jQp1Bb0GK81enRXYWoVPIIxkG
	jNSFR+bCF5UAPkcnAubpZVH6LOnCKFSLgIMfTpOV/H8t4fhqAg5gGmxRqwwYY/x2
	JOk2HEXT1gIpElvyMLs42OJXLSTg67Unw2QpXLZLIGs3meb6LmU1pO5thAXGXoHn
	hnRMDz8KXfQ52PKfeQy7NIuhhPLfyLvmOoSSutHT8VGCRg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thnjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:57:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so1738630eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951438; x=1798556238; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
        b=XUlw7DC8nQa8DdVGBGlxCvb0m0dShUQ7U+utoLVjox8vcUkaMtckDlseClhcXoKgEs
         N13PqEtexxA9jFjx7roHtXAJP49RwRa2SVxV3UDbG8do2sZG+JHIcq6uk3rU3eMzcIeE
         tSmCyl9cvFfECJT4f+rdsWGBmCp5ZUjomrDD99FmyAK0S3nCtBOxVBinH1YsWdNL56/W
         z20ByCYE1YYHAcZiaetzmXJHBm60Z90skfJk/HKwWAxLeE8yB3AoTwZ3wQslYg6KU+bd
         L0ErLmIFenVeYPPUphWNLmuQF0//FETdM4PaJM33ztyHa0WwhxOP5wM7bRnvfYbZjKzr
         DqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951438; x=1798556238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
        b=0Tz6eTwyBESr4V7+Ucvx8fPZoO47Xxm/oVmyaxnZ6hzuRTJbuG4+v12HtBLttiy7XD
         t1RIRhp8DXOcezgIarLPqa0jW0VM1KlGTFNf9pGO8zW8MnFcGBsIRJNT2mb+ta15Hh0M
         ncvAQsmRbGCmvPnZH/hJVeitZGBHY9MRfgVP0z8tXAN7Zae02tclIcezw755xHAit8lB
         fyfsopMq2D6goaTmEpLV27QA+wEcKVLGjHZaS3fI/uKcPlx/pKxhM3cYGdvZqj5Xtt5X
         8Qx9sO+o9p7TxG8ginR3HEoktyiLvAG/TC583FAmjbJiQexq0EH7Jnt/LpmOYcZrvETz
         iqcg==
X-Forwarded-Encrypted: i=1; AL+hErE48YyIfYTVQvTYlu20Ca5PNdrGaVf+7qpmtarn6ro9KQyyHYM9kFcFCgNKCdvOD5xqjYlNeArRupiA@vger.kernel.org
X-Gm-Message-State: AB4q+uFieFFTfAWBo0TSO10ZHaPGc88tQzh5ixf+QnACesbGcPlQZ0Kg
	w0fMwAUbPO63eY5vfx8wJP6LPkykib2/qpxb04uEUy15xj+HU5AeOMvDWKlRuWTd+lz3bfNkG6R
	mBij6bHm/UQyObIoOd9ah6684ETK9Pq/DFvy9V9j3nv5iFzrnfIjjOffYYCH+Dcs9
X-Gm-Gg: AZFdTZdOhOSFMvDcBmJlmmDZXWfyF4hPndx8r3I15ZY4ButiiRleB16q8G4yZUAgP+a
	hH5z0TjC0lbSzhwxaEYyXgyXV6CEn80zr6mLQgp6O5ept+pP670jpZpnBesoQh6yBtJkpaULzDe
	o/958IDhI5APJOggDRxOmqKaZV/hrr/dcNTv0x6qIpgDy4dc54fudva5ZGRXRAW0fDS7GdHR4WB
	gG6Um+mS5Ttd75/NHiQA0Gt+vTmq/2mtgqlyEmCuFIpXZ4G7rNhuQoNcp8NFMbo79MUwX4k83v2
	rTgRNoiBq2GuSp/zGFmBzNr9w6tzsEKmDODpnPaTqL748LM0fzptiwNfX9PtcjfqJ/ODNaxUpmq
	0doD8I+sjNyILd7mDE0PjcHBAHPtpkNHuNO7R2KVMlH/qUlN++1TMCiT9MrPuX6SSLRcNIqznPS
	VkG88apDgjUMo7U/jZ99xQw5gKqA==
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr3575042eec.4.1797951438237;
        Tue, 22 Dec 2026 06:57:18 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr3575002eec.4.1797951437554;
        Tue, 22 Dec 2026 06:57:17 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm35691851eec.19.2026.12.22.06.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:57:17 -0800 (PST)
Date: Tue, 22 Dec 2026 22:57:11 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Message-ID: <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
 <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
 <179786915085.75427.12696942905916941345@oss.qualcomm.com>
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
In-Reply-To: <179786915085.75427.12696942905916941345@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX4jsqUyjSc1yW
 g9/c//AMGyrjdjgKBYGw7kTJuISmwSjLZu0tKxgAbY3DguIl/C7jLwUMZZmOyv+w2HmvzFSao5a
 NgTn3quBasWj3JbnaBLHqpx7yK3SaMU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX3mq5edwfAVPJ
 7hIIZFHJV/M5peJSrd3eB34U1Fe8nlQsZMsGhlMeFhrwASAONSDzlZxehSaevo0KyRq0eD8x+X6
 ood9kkjq365U4pHoJU271FADu/lBNb35LGjx18oDe8QfY6pNNsAqTWqM42xfUpCQ1WhDmuhqkZ6
 SDRa0XERtIvdVVGOxY9ULvSzqO2K+IOmAiyCCe3XID1xle5kGdU50dVfThLoyOoLqX/jH6/fhxT
 4p6SrpdShDGu3hmZHmUe+nKu+/CEuvNSBZDOsOFg9HLn/qC/d9+KwVe6zqcpr/f1bv3WGAyKjwy
 ndeS9fj+3WWnXS8CThF0O0xWY5bdHopmmg30lYu3r9HeLSq6ITvFksXLxPf3nIpImEQPLVy+IKC
 Io88qT13hwVwZlEFAorhlWCgRzJXTxAVaSnaMg8rpcpvYWo3pz6IZ4K5iD66IIU/HHoAxiIA6jx
 1s/xHGhWr6Tg4pgjoWg==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8fce cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ILBOBYowt44dhA-w9AsA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: Tn1s8LOCVwB6NfD8Mzu81YH3xdtOoyok
X-Proofpoint-ORIG-GUID: Tn1s8LOCVwB6NfD8Mzu81YH3xdtOoyok
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Mon, Dec 21, 2026 at 04:05:50PM -0000, Tyler Baker wrote:
> On Sun, Dec 21, 2026 at 03:08:13PM +0800, Shawn Guo wrote:
> > What is the setup this reset is seen? I would like to reproduce it.
> 
> Nord Ride embedded on next-20261218, with both meta-qcom and meta_9_4
> firmware. Enable crypto and cryptobam in the board dts, build QCE as a
> module and reload it with the algorithms registered:
> 
>   rmmod qcrypto
>   modprobe qcrypto do_register_algos=1
> 
> The self-tests push the first request through the engine and the board
> resets right there. With 0x1681 added they pass.

Thanks Tyler! I can reproduce the reset and the change fixes it.

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

As it fixes a hard reset issue, we may want to have Cc stable tag.

Shawn
