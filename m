Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637564;
	b=Rwr8cAb6nVmWMX9vhH5U0ZvfDQxbUJ6OASjH8axtvw26qNwTeRtPoIRBO06PkFqkiS4T
	 vRANrh7j+El5GIxHBhYMlF6FT0g388DtfBEMJNQU6Yh/NkeDWby8l0etAPdtq7aerFLLE
	 +ve1oug2CgQrWuqFdbSFvq9pCoZqWQzzsunkepKrz35WXVZGvPjtXL6hTykOAGM90CLzA
	 l8ZkmDLzq73Jfw3wJTGcYic9HbLYljRwHL4lEUxlCqPb9GVlzLdMzmqSuagXcqIE2AJSU
	 FPT9KV2SZFsr5jtVzgB3P0ZesrE8wsX0Y4AGz2CFysh/VjvLcpjepcBHhZqLcW4oQAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
	b=Ehb2ER3rzsJLFahDqzfHi7DbTIUfaR0rRIzRUYkXGkhVAYbH6qsRPZFg6ECxG0na5Uxe
	 cVRmLpdh3BOkafos656qLuPqMpHcbbohuDqGH2ktfTke+ZyLzRiPeW+wJjW72is5TBBnY
	 e0ECjvuPYlexS/TRKpHBECYhL0C9xXXOhlzDV8m9OY3BfNJc8JyAWGqfUt7jxs6139kRB
	 9BDiYWnha6osyQYsGP8ERgP6n+KiAs+oGc2OvB3VY1bOilZiwNh2iAumbCKZYm9uxe3dj
	 94OXDR5t9+VJlb2oHGShByzge2dXQBCL181odwA46/41wzda7wbzCGKWlIfyYcKlfSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTGMmnJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TAeE7NrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E067D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E067D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTGMmnJF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TAeE7NrW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvCl1900745
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:59:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=; b=XTGMmnJFVifOOpZL
	M6j+I/wJE+EGuu/jW9J1AwudKWk2taglx6cxliE8jqogBT/DPzmeQkZyqQbdlFAl
	BNROe8wuvJhK/zUNcGCF2YjjNt9e20eJXXYS35UGqj7xT5VxUpOjoFTy4Soxs7Ta
	FXZeK7vGp7WOVVBy6sbvM0du6/5hSnUaViWNNOtgVZQuCFfMtj/40Fr1tUoKul1H
	8Os5DHO0zzjP7G0ptVQnJ0iLDmOKiFTYP4rgpdv0pk3aJUCDNMFdHFy3JiCyiKw1
	wbKnXHOJT+5g0Q3+zMEGUbIY/al1AMOyFIjvkVgTAeKBBfcyX2I4yugynDdhmMhW
	KEJJ4A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s5n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:59:23 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67906c453b8so5790878d50.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:59:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637562; cv=none;
        d=google.com; s=arc-20260327;
        b=V3iZ39hWtrOUGyyqK0OPhMBLEx4tTcDz8G7zoXkccA15J/EdltP/jMCEJ7/GXwHcKu
         4PK0ScDmPD7DGFegfqwLN6drK/0M9fL9/JPIJU3XfKXlt+YHYkbL0F1MkO5ax8h8O1as
         Bz//fyo5N/1qQq4wMusm1ETII5Eu4U9JeGn45vH5U+i9SjGe+S2lDT4aMAQizb6NCzMs
         c1nDLM5wI4opl4BYSNRVk4jELpdgzVeZdM6IvkLRkyVfRUH9ijhXPzfttZ8enZ5CY4jO
         /4MxPjl56JJimTcZHJu+Ky2gFc7hozwOfEIAFrT5hhH0OaZaOajQad+f4R1cvCMIesaP
         R/Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=Era5JHf6+SYN/+2wgW+v0eJ5+M1KzEcwGfZUG8fQpSSQPIE5Tp4manJnRnr6Ek0xq6
         mRlTFb54exz56VCaB695ZcFbF+5HRk//VHmWJRyDma0okj5+zITJIMS1NVqDo7zRcFKJ
         9Eywjpe+5GOoEuuCesbWT2u6zXH49ziXwxVdFqHCsnDijcyspe9oeRwfRjYrxBvnhPYI
         r2+lQARwIAZjrIbXkMatcvhZGSAbd94Ece9TS0DY3xt+8Aagp/Epsc3HRwxWV8tm+R0K
         7mfKT6AYIU470VQJpD3WmFj7MGXI6Mhvgo0I93V1dtyZ5w6gvDlOf/ZVQhYxiqTeLKlL
         dJvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637562; x=1797242362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        b=TAeE7NrWHqC0YBBRcQ4Uz1JQQtFG2kVmLH5JL5pJRwTq8+y8FEqij+zNYGCs01BnsJ
         JgN8sgCN6lddNioHkNEjLPvP5dM6q86ygFEreWIgr6iKm8jEiwziEpF+Mn5StKsaayO+
         74+yxF5cqmb44hpKwje1HbyQJMXO+4AwOaCHgF6uWyDinu0Wv8P+bA6W1PYA4C2r8NRy
         ST4dNqjgNKB6aWY8JNXMLMgQV4Fpy8FhBfplF/14igigtPL4Bon5tJSbsOFO7Yf82YWN
         LmzsprW+DS3QA054fHO7+8ND+ursYInJzpyorMAE7E1FJJH8Wd/7JU4QL09E4q3gu5N/
         BMaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637562; x=1797242362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=my7bmF5St02TvK5PKEj4IzlVpACCPFAMid2OJM6LA9M=;
        b=ClOpiQCzlhrtQx6CJGXoeLQN0yoMUVbISsoKBwCpfnE/I8X+DKMtRn5vAZWyE6RedP
         d9hzhLooRF2LOP1lc65HQ7gSXsvuQUPewygqMus1N5hmPu2JoDRiSt1skqqAMkYoDDJv
         TLLlSiRoDuOZWk2maF/Tcdd5zHnbPX34CJrprgiUH150LmBeurHfp1aMj3Y85dW9j3dp
         v8IgZvS/BWB7MFXSeAo8S4PMKvi5+JKuemg7tt5I6AFZabkcWDymxLb2ZYP21aR1FTMT
         OSTVcgX6SJ/BP0qiSMI5u7qlrCdr3HHlzQhs7rmG8dzeFgE4lESJij5Y9MOMNUCnV6en
         r5SQ==
X-Gm-Message-State: AB4q+uG6PDAuzAYw3qCC96NiQp/DnXkKQviZPlGQQjW+RyC+9fvdmGp5
	MLw25q6RZN/LWJiDu5lanTrBGoej2hMjLIPNfIlAbb9g7iw348AA7u1gBsjD+xkLIxjx9++ekAM
	OfCXfVxuRzN3iH/ir4luGAJBFFBH+3//17TdvnEeK/0p7U+jIqYXXsSP09VjIDON2IXB+HXv79V
	vVs8lJaF1jr2SaQrZqmnCOvtInvR0PPJPW3L66QWg=
X-Gm-Gg: AZFdTZcvYCSUNjHgZEEfS9fROZf5EJTcWgGuS1PjDkecTNarCreI08pmF+01wCaj1ZU
	IZGRc4/aaEst9i2Hk1OMKtC+gE9FHBSCq3tv5xV3rPsLe0YwXC0lDbVlcPF4AxVnMfLBuCNFthl
	Y0bca4n3JyWgqGy1Z271teYYigNDPK7skqsv8wyqMlgtuyv3qTwW99agMmUA==
X-Received: by 2002:a05:690e:d07:b0:679:a5fc:2f35 with SMTP id 956f58d0204a3-67ecdfad73bmr5859502d50.19.1796637562016;
        Mon, 07 Dec 2026 01:59:22 -0800 (PST)
X-Received: by 2002:a05:690e:d07:b0:679:a5fc:2f35 with SMTP id
 956f58d0204a3-67ecdfad73bmr5859495d50.19.1796637561574; Mon, 07 Dec 2026
 01:59:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
 <sashiko-outbox-249228@kernel.org>
In-Reply-To: <sashiko-outbox-249228@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:59:10 +0800
X-Gm-Features: Aa3M54pDlClaS7Co-NprqUqMfc0rrdx7wiKEPVq_0TtDD4bSW_cc0W_BvZ6lRyA
Message-ID: <CAPTcHHTLuws32Khch9xrSEsnncEDnxJZWMN6honAebkUVo9rzQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX4FFbvx5uiCzD
 0yeeuf6GgnmKyLwq2B7V1B1qhPR0N2qvEim1w68aelTDQgV63C3JqCcwFYr8/FI/YVyybB6xkmD
 GEMkpSNTEY4lg1Psr1MXDNXxoDjkURB87JTc+AEv5FUe/kRHxI87D1sys8LoyED6n9Y8avL8hFS
 Le0kbOegqaIt4dwRlD5Le7Go1yEneuqt6LOvsff0cuyyjnkJ9Q4IX8raxEYJ/+iTP74dKekG+YD
 +lrYaRcUP9eDDuvp3HjOi6Y88UsK6IYbmQN3I35e8Vzz61ps/VhXirpyiGWwmAgTW5mXYqHDiBi
 Azhg3bOkcfnxEUnjqU/b5JZ12EOVnfQ719oQ/wXW2TDLtcb2WpXYxK5q3BoGXbBsb67zaMLdb2w
 6LD0zLA/qww6bamDDhCd3eNFwL/Rc6xV+2pKE1x3tt+ebM5NDTA6VmBQBzJ+WADfg3Sag/8qRn+
 4F45z6HkaNqbMFvV3eA==
X-Proofpoint-ORIG-GUID: saMcenmHecc69qG0cY662-XDNDy2rxoS
X-Proofpoint-GUID: saMcenmHecc69qG0cY662-XDNDy2rxoS
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16837b cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=ZLYmAoYsv3YE3flRulwA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX+U2sRv/SQQtG
 30GPXiUXQz3ogzKvnxuPdFTcGD7hf6y0rjEzA4Cx7beEGA90QrcYgTMFfWfl4EuaHMsHAwtcOsl
 H0Ig7M2sJTtN4Cga9t4nnoYA9lYsyrE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029

On Fri, Dec 4, 2026 at 2:30=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC as module
>   instead of y
> - [Low] arm64: defconfig: NVMEM_LAYOUT_QCOM_ETH_MAC out of savedefconfig
>   order
> --
>
> commit 95a7c71fcd811c52dbc5f369086db485010b7e63
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
>
> This commit enables CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC as built-in in the
> arm64 defconfig.
>
> > diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfi=
g
> > index 7b4985b29b21c..f7355450f22e8 100644
> > --- a/arch/arm64/configs/defconfig
> > +++ b/arch/arm64/configs/defconfig
> > @@ -1728,6 +1728,7 @@ CONFIG_NVMEM_IMX_OCOTP=3Dy
> >  CONFIG_NVMEM_IMX_OCOTP_ELE=3Dm
> >  CONFIG_NVMEM_IMX_OCOTP_SCU=3Dy
> >  CONFIG_NVMEM_LAYERSCAPE_SFP=3Dm
> > +CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=3Dy
> >  CONFIG_NVMEM_MESON_EFUSE=3Dm
> >  CONFIG_NVMEM_MTK_EFUSE=3Dy
> >  CONFIG_NVMEM_QCOM_QFPROM=3Dy
>
> [Severity: Low]
> Should CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC be enabled as a module (=3Dm) ins=
tead
> of built-in (=3Dy)?
>
> The driver is tristate, its Qualcomm Ethernet consumers (CONFIG_QCOM_EMAC=
=3Dm
> and CONFIG_STMMAC_ETH=3Dm) and CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm are modul=
es, and
> the NVMEM core supports modular layouts via autoloading and probe deferra=
l.
> Building it in unnecessarily increases the arm64 kernel image size.
>
Make sense, and I have a validation, m works fine. Will change it to m.

> [Severity: Low]
> Is CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC in savedefconfig order here?
>
> drivers/nvmem/Kconfig sources drivers/nvmem/layouts/Kconfig before the NV=
MEM
> device drivers, so make ARCH=3Darm64 savedefconfig will move this entry
> directly after CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm (before
> CONFIG_NVMEM_APPLE_EFUSES=3Dm), causing churn on future defconfig updates=
.
>
Nice to have, will put it after CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D4

pw-bot: cr

Best Regards,
Hongmei Xu
