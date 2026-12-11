Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002881;
	b=nN1xo9Daxr1NFg9mBNQ+Ws/k1IxdZa0etJAiNdcwSUjP/3VrF3+J0ze9k+Wzyagx98/h
	 bA1qUfEXRTiiv78YmNC7MDmL7kOMyv+mzfzgbb5rhEKk2aY7ytzz3XnTvD5bi298iJS6V
	 LYWIkmELaE1KjfuWqC6vFnhUSE0fOIYF+btgUsB2YwnZ5D851mi11ilOSQTjvVCGhC/Rf
	 HQM566kD0AXFnFqreYeDz34rhYXYHtq4kERehUPBHEvWqxpBIKyTB1j1LKuPI514eC20C
	 PNmjtkTNEfu79Ygy3tIv3ZJwAG362iyUpTDsYxzbbS7plAU347BLBXfndq4rg90bkRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
	b=I+zlS68t1dbtTEtLsWDK5jSqZzvU5esKGtA5vzoRQLhxVAlUq3r0gfelrgOK3rjlJLyR
	 tK7UQoz5h73K5gwqwBAu7REmVJR9gZecz/91ClnTNjyrR8IEk2TOn7fvWTHyagLTrOlGb
	 xT2RXi7os3cF98Uamgo6vguuTh5/2lZdw/k3m8K0cxBf8jAFVWHXnOtwot3X/gv0flF5S
	 19a6rsX02kzVd7t9FhXpqSR0v+S4jsQaAJkojJvhFBvuJ//uTte/DuiBTTjlY3guPmMtL
	 /rF1F++U36ShnvVNyxLevLZxnWY0RHO7zsMXD/U5GywsfYo4oLLDuruaskYFrNJMjVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD12606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEve6f2837464
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uux9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso530554241.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=ViLrAkzqMeZ97aO93LFFlHIAxbpwTcu/QiLAs4PAKu4/0ODMjyDehIrKPcK3jwtLXM
         zDGH66BlLTZUtbPEJh99A82LuMeZTMlFLUlQAZIbNlhxUw5pWnjN2k/DF+q2Lyscp4Xx
         935hCXRFjtENYxWEi+C0UrQ/0SfstHrRSR2GZE9268Nko4aYOFrX8L+cEjF1wGmOD3DI
         nf1poJ6PW19wgtB28Kxp/KacRdwlao27Zc63ZaZ9Jja7+CNCExwX5KKo/kqqB6g6FUaf
         l2uJvS05MX0qPEtg+fdhGEMlXOkwDzR4ev8HCuvix0w7wazc+NIJEA0PDlO9I9B6lDAq
         ObBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=/d0xm0vzlm96lWqNv7s4ByDiX3lBo6TGV0prYlb61YE=;
        b=tCDFHNL3UglNsZREomORCFkSsZWIoJJGimZeNnrbHwjsNGuRHvu4rasJBpUxmCMzJ1
         wTMXRhWUzKV9/u8n9q88M/9A+O1mx2DixhwgpeONhE1IKuHUI9qO6LXSZtaMkOhhkfzr
         wRJ/xXPn5tn6toBTp3KvDKPk0yYsfLYWA9g08eaua6FEC94hWedj0WciRRvB4fmiKwcX
         P2/M/hyliiDdUUHVU5b2qmm9yQx/uCq67neQiVEuwddqTTfnORXer27r0F5xNBIiPXJa
         E8hH2PmejKSzXA+6QnvtpD0CqMhC6BHsnYPKQ/PuAsmpQ/QgD6yJgwH1ToJgY1JAUDaj
         0YtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=KRtJ3xVoDVwnZZY2DMV+JZar/ozeKiMPwkpOdtq1uof8Zfl5W06EeoZdaTOkMb3boY
         mJtHwSFpYgshPfR/oG9LeOveUusQyiDapYHbhyE2XMGsKaKIwBpn/5LEqoXxKpmnSlJC
         64O1UIjrtW2K4RYqmQcCdHQijne3k51xqJPxXnJnVPgNZtco3XZVEEhUQ8OEH4VqLurU
         0gwdf2km36HqobDumhoxnol5vv/3gyw7j9XdkSx14BrfhXQygzdkg+PKj2SP+Sp1H0DX
         f0csdqRU2m/MMpVcWLiYZeYp3WYwF6FVh/LMz31FHXFAAYxlhAe0S6phdXpyaHweUZQC
         eKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=ZYfpNDTnOLEkmgog9aTuNZ8W1GqBfaO8G0cyRNyEeFZlTwCxMXLD6Un1uO8NwwnHoG
         rjqRrbe5aNaaVZxu9rQh6A9Wr6BDWcPrJVDhxVa1BrgFgYqaRaAq4fugHfJId1Hfp01B
         oHy2tchH2+ChuANy6FK7Rbu+bg8cwmNw196ntv0r+BqK6SzUYk2zPGttY1X+1sU5jk3Y
         nwaAluzcgA4lfq8WNtvsL11y/Q+9ax6imIup4KPYG+l1joVtOfrZIdMUFb1cKsWWecEp
         jMdvFpw/MqgfEFiPKCb81LHDUDpUbI1QDFsm7J9m/qRwiu/wv91bW3USNuwP7bP5k9Jm
         wX+w==
X-Forwarded-Encrypted: i=1; AL+hErGfTlfj0lwH7RBjgBDT1vjxndZjpw4wiiZ0F6RHjLh2l5A0XlDnLFXHtiuU67/4ejlfV1rux0qey3aJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEJsS3aOfhAOCQ7dQe+MlfINj33EhFk1nhrAfTqnZch5rs4uS8W
	w2k7+Mwg4vAolwdQ4lUWPyXdDeikn+yfsmDG2WUbzWz+vR2Uf53ezZlFz0JW/NV4iDeMWZRu3fX
	X2NvPXNUPHEme6Ll/76epUd4WAIPBR5+6AaK+ceSIgj3tBTMAnXmtoYvHB3FBkNKZMWc9uoP6dc
	X1ckQ8EN8Brbu6r+3GMBM6rl0C50qhvN9mY1S7PBc=
X-Gm-Gg: AZFdTZd5EPphbHEYfRkTD0OUlKGqGge+vvMW61iwg2OO11Rt/lFbrFRI5asZstXfsUU
	iEpfFs8N+Ib41oAmXrMEEsXsW2EtjuJ8JzdTjggSBxrk6uziB52Rjjn8MvLh4xj04EOMe152rKQ
	4zvUPKVRJ7Wiik+T84qjBhn7qyWpMJgKeG1q1YESDLcHPJiv2/7c4S58QSMR7UfzkzXyJ4
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462154137.20.1797002873881;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4iaTmDsbD2Bb
 +ac4EJhio6NyVqxOinQKs9pQ/aOyuX9Fqv3TLAE5QDFX6Xf0CIMNfV6kl0n025pAVkl3juSj8xn
 JnMtGCgGd+ssI9FJ/aYyXoLiZ3JllS3BtkacnR5DIV8Tcq3TZi2eyBxt9Mcki/eRMHsYWftd9XL
 N/gQTErpcJfdzrIls5RjKBkEkxDG4gMboASwr6xtYDzyHzxyk7EZsZ4psEiFaqGmAWhOeaqn9Hg
 UOdkXmJODPkWykf3xA6QE+Ku33VSi48/L2ODjNxAix9ZLTjiO5dTOaxx2tL99oFYAEus9tYtI7n
 +XojDbPWVC+VWK7O25Btd0tiq62x31yotOY2tVrK8BBQRpTQ9AV1rzkbbDEg2IKQQ7fhExbhDVt
 tZWpnI592TlKZ62iaLeJPfwrHXRsHzpIAQ3i4DuJ5Hwu8y0p82eUIFwyUiouLHCx1TTHNdWFK5j
 2Q3FQqkctjeXXjJRO6w==
X-Proofpoint-GUID: S0cNc2swGE-0xxqIirsML1L7bG_XW_lA
X-Proofpoint-ORIG-GUID: S0cNc2swGE-0xxqIirsML1L7bG_XW_lA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX+VZFPnwfx0MO
 VwJ1q3Oyj03LCiCg1rDqFSONKZTm2cIwzhXXCaLvacEZSy29xkswCGF4EcmhElm3Et/ZA9SyRvt
 sTYC5f2iwsxfWp9w9N8dWFCSsDuBpXw=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c167a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe
