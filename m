Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265073;
	b=VzVxKj5lv1M3p6j0QoaFA7D0vO8SiJVcftXC4NSItTMcjaSsV3gb7s5srMyyoeLHRZaS
	 7QdGzekXx/svFHKg8RR+un7INz6UQD0HcEAvg2qadNH4yYerNUrGu1B9kVAhzDRTvvAip
	 e8HcwqvRFCEtkvA4cofOMm+kMMfYrNXt/xkorfWNxRoX1QtIHQXULt1Yxfyfthzo9xJIh
	 lYx2EVivL3acdhVygW0k7Ass6GZuL24pVh9lf1/Eq333+tKIixvUBb+RmPX8vquxEPdRu
	 qRziD0cLBEXJI5BoebfFWZAQfkjuigxefpEi9HYvhbb8vnCP41hUXU8n/DGtesTDCIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
	b=jBg74Zar3ghQefD7I37ByPRI6zSu4vdBTlTS4rvNz1VS1ZykmcdwzL2r7gxUlVcInfsf
	 3BTwD3AkJeUj2fJOjbdNIfWQqr1i8rHpsshit5szXVWV+W56+PZWg4mNMlJRB6BKae+fD
	 DdFj+5ocyLqvUogA6tQfRRYuLcK0kp8WMdAT3DBOynL/6AbxCh1WOsW7KD5WrqovcOr++
	 qKQm60a51pOKUwRj1ChQI6AZojWJfCTaKw7VAfDSbzzlHVHgh72jKU+2xToZGSXKevMct
	 0dMo9NnVqGi9yv3ywhh9eOKdP2/Amu3qcbh3aRCppMdjXqu9tCs4FwjsuLthZpNLxRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CDC606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBD8D4009862
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=; b=IJYwYUw540k0pVnm
	oIJBxcR5LYvFnjFob+Qcy45B66FsqxtC2mOIYv1qNeiRrGhx4eQ0Wy1AmWdTVxWw
	pEDi389dsNwe2kZBztvfUwnF95ricI/liOjsvqtLGZGDcT0ceY4KmDWmAOH0ECbc
	QU6QcoVuhWtJTep39rWN9k/qJhYeyxnxGgxUEuSyCrK88Z2/rzRlNA6prb7DBHs4
	9aBSvv68U9KeX0NyY8+wBBb/54VSzzAlMXQdqw13vut9jj1ZvClc0BAinjgnIBMb
	0dNThXQpO1b8XWkBeq2fdzC5VuJRJBqBAznkXBupoBFQpi0PkfuhL8md0IqEgL7B
	oiz6eQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks9ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:17:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso5271405ad.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265071; cv=none;
        d=google.com; s=arc-20260327;
        b=TmVYWZEuab0MINhS46i/GPG6E3bCUbU+Q2ybWzv2j+IbCJFvKxlzDjJMonwkG5n3ZW
         kktPuSRFTlE/V2XKC6vVipMMZfYiU2gJjBwwviPz60w666SdGIZFQnUcQeF4waW32rnY
         DBYGik/dAZWsbXLJDoCMU6XaX78D7uTMOmqn6y4pnnlAFJZ+kVj0M8lOeBvdx8BwJdfZ
         s81Cu7a5VxfChBPgp20V+SYkw07Z4rA60gSJDA+zADRf8kKKSFcF/mcVPvrDKT1Lf+lB
         IDBysxJztbXKQwF7UfxfKwtItK3++VJwvZeu9lAoqffblpApg7NZfE1vLO2zwMggK2RU
         amNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        fh=VNUNuZy8pXDes/Ju78fD+XYNcLKSVJ+YvXuaEeWeWO8=;
        b=SKUDf7UKGqO/hy8aXSfZSqtmW9qnlilIVWI/03M9I3Ysnl51nh783MDvxTkRyEPc6G
         V1y4+aoR0U02+1GAfaYKdLIybxMrozTTKEov0MSAQu2lhTKfbUrFSbKbZbQPes3/6nHE
         ThNCNgOHtph5jc7/O+h27Plmqf6xB1mTRCEBONyEexNiWg7eUesj3hV5QsPsVpGUBhDH
         fEfWASNW+Ma9h65Pxda+1wcHZ0IQdTLxBhZthr0mMGvcLOHMIQL35fXw7eDcTY3l2BmR
         IcuFqZ9gueGeXTQXdx9GropdaCS+09mkjNeLN1xpc00d3+GZjJiFs5D2W1yuosokfhi0
         aJrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265071; x=1797869871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=NxbrmVPnrIbsv8s9Tf3IiugurLHNhRtmeqg0T45SlrZPQ0ThG6s6+InFR4/UN4xuo8
         0jNolFSI9iVn4CY8wb6vorXC7DH7NaZOPVOeWsxZlLxf0v3PPbHcLjl+IjRny2ic7prp
         zhACULLSaH0Su4b/yp18PIx0bxs2Fas4s/npNlFaVXkdvQNDJ8kEMqtPP2D0LMH8zbAd
         3Y+JM6gkwKA0pLXEkr3uimZ7svhNcQx4+swo4UC0IYNCQ1rlqAmHxkV5zYSd9mRfYDjK
         RGx4OP6Ny7ZDrTn8q01ijc5LuFyV6G5Vm5wyuMpKV91Fum2OnSccXH4sS062ep9QSI2d
         Ezdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265071; x=1797869871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=GyyEka6A16vBXR1UtYlisGqEjcNCDCUAdTG/HQhgwatuKD7g2xnELRfCg5ayrTbeTm
         W4oAMtfGMq5YXfEvLXxB71eBwhNqiRjWBGkSLGS84/7nckW91M6vJL3hJWO7yUjZdl/b
         bTkODzUFig+A8KBaTgr/HKsCmavnn9XCnZ13R8QVHprTXrpRrYVohLigLoDPojVz1vr6
         enjItKQA7lk6sqEzrU5/ryJEzKSAYzdjn9DHnMq8k7Q6XhgvLrqPRvrGE8Mz+X9VboDS
         3/89RWJHGAv91BofSNKcSa/z2Xl5KCSsb4wmPbCKf0diFd+1UmWp+Veqr69tVa5fMenW
         PqSQ==
X-Forwarded-Encrypted: i=1; AL+hErG2dPd2VA3kpxfJE29w1C6by4fYoPh/NJSdX47avcfLxHVX/iQ0ADBscM7/NBsNNAmR6WBB7ZJYHipH@vger.kernel.org
X-Gm-Message-State: AB4q+uFgjaL0hbXi8TNw4IpHYbtqGe8CzqpmvSTEgIElAsar+6SqX9Y6
	Oe6i8ymFThEqcW6ZWKZZ8IG2+jOGZnzmsUsDuH26Dh+oheUI727a8XoOouCmGcHJg4Q7yDEQXVv
	nCwX8MqdFy/ePVvUuXmJBFohoi9nvbQa6TtjyHhIEBzf8D2QXFmXmwpqUYL6ugQmRFeKIdtq3/k
	JMwjbiA9qIQ/jbHpc6JJH0Wqo87tugkkKdn54a/lk=
X-Gm-Gg: AZFdTZfacnSjbN+4VRxd+DXDeOTmVY6GFyUt5OdzidTkx+K6QwjWVwbS27xjvlCFEZB
	fS5GRcLUkpAVT3krxqNGaMPYA9dkbXJ1dTlSQzLhiBaHgupiOJD9uLJmz4hGbeeDMdEGTD/3q9g
	X5uC5iRlyxoz35rdpx3cqEG7bM73GfJY2X8Findi5vRcTl89mqqxMZbc2QgUF7b1iqtdqX
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f49f519268mr54055365ad.17.1797265070727;
        Mon, 14 Dec 2026 08:17:50 -0800 (PST)
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id
 d9443c01a7336-2f49f519268mr54055045ad.17.1797265070255; Mon, 14 Dec 2026
 08:17:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:38 +0100
X-Gm-Features: Aa3M54pjT2shMlVV2I9A9q3GcFPibFfU1Rh9F_1RGyZaZCBKoACxKJEUozYoZMM
Message-ID: <CAPx+jO81et-Mz7pOQor0MDKDEDQqLzkFHQooHDhZU_PHtqFpyQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] mmc: spacemit: Introduce tx delay DT property
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Long Wan <long.wan@linux.spacemit.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXxWPEKFVOoiW/
 pchPasA/uymEafhTvgHGNVQnEX8H6cpt5Tef7OrWzTZ/69Nt+S47S0O7HHkYvrOaUvtaHG7M+Ji
 g2EdsOyByzo+WpI+QYJDV5CPURqxLzYb1qoyh3rd05Kq/sUYeJYrW5tFtoh6h4tL/2m+LimZjOm
 n6I2b/gdrVFZu2e0CMxb+cHhYYELkBJsQf1uJBpBn/hmwdNrg/k6gVFwKzER3c7gl5pbQj66FRn
 +yQQ7YNHUBRjbvGoQq7sgJvRA/GfoqRke3ouUTysLPe9trmEvOGIl+vkvhs6wDbw9C/rVv9d0LR
 zXjl1H0jE/ElyUg0m3kZe+XGMXPUfrdxrej3j1YhG6YScCg5GJFDkFQMz2s8SqT9LHhf8gkJ8eB
 QmNlH9iEmCjb7XIdJSpII4UT18DRBCNBxDjRxooh8v6lYEVeYdyoo5nSr3yY3tBrPm89HnzPJEp
 +m03quyFB4Ia09/Uh+w==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2016af cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=3A7IWNpJ4ZjO_9sgaSIA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: VthIT3rhSbPMW3Qhg53arCwi75VZCgp9
X-Proofpoint-ORIG-GUID: VthIT3rhSbPMW3Qhg53arCwi75VZCgp9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzZFkZRSJR2WC
 NFB6mnM01Qy8mnU3MFtvMVZHm0gbcCr2aWDFKmsCv4IB4f5ZQjCOnINEI3X2aRq7HgRsiTP5hCF
 rBmc/xNZ/B33Lji0BEnhhONOwje55/U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Thu, Nov 26, 2026 at 12:04=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> In this series, we try to introduce a tx delay property for SpacemiT
> SDHCI driver, which used to configure the step count of TX delay line,
> it is needed due to varous hardware layout has different tuning settings.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - drop the idea of introducing a vendor clock-frequency property
> - use type of uint8 for tx delay property, and adjust code accordingly
> - collect ACK tag
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-dts-v1-0-4e79=
09cf4233@kernel.org
>
> ---
> Long Wan (2):
>       dt-bindings: mmc: spacemit,sdhci: Add tx delay property
>       mmc: sdhci-of-k1: Add TX tuning parameter
>
>  .../devicetree/bindings/mmc/spacemit,sdhci.yaml     |  9 +++++++++
>  drivers/mmc/host/sdhci-of-k1.c                      | 21 +++++++++++++++=
++++--
>  2 files changed, 28 insertions(+), 2 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-dts-579b17b1e205
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

The series applied for next, thanks!

Kind regards
Uffe
