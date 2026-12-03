Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263951;
	b=ZdM9AxLyEPTerkqTsw2R4Gt0IdtJGdaEcDj/OWmE3u5dSRgGpKgpdRHIzMntCkXUMoWs
	 LPtCFPE0MCK+Yuu4pH2WKRDPplgaexcw9SOvan40m9TuJXjctYpVD8e1a1Unxn9Fltz6b
	 XY6mhe+Nq4brrsGvo8Il6kF3gKpqMVPLup0IkjC1xJVSmoB95JfwlazlzaRMD8UAGBvur
	 SZm9ZWvDeB/6LHX5SYJD1fd0Wg1XrpuMtvj4fYM/FYzzger2EG+KI++LIwNBxYIIUNVd8
	 xU0+xQm19Fvcwtpz7rEkCRC5puuMW6rMNvWTplP9wFwUcbipFKsCRXrtOWgeSGfo8zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
	b=F0PdxLSAFY3yNyT5RxOYfnsjSqRWfCGyRi6cHssLWWvQKB6TVdMTzxSwNtR2Ll84v5Mu
	 ZugAILEPB7Io82XkaXCIQX4JUG9I3+ZAplXK2BgDfz56JOnmmoAeDlsQ/PjvlDvqULps0
	 TBnUmL4BY9677+3klghCT0OZIYlzVCa7J78uFlv23PmgjWuVwAZQunQ3/yrfvR1tQvSa1
	 L8JAmlXiELzaz4pzas8We54asf409BEYCybIWJwvDVHkbXHRq0TE2PZqXHPSAQqhU2C/7
	 euu5YzkCoHAPezl/NeUmr6BLrcVOtZTmNHnxVttl6FxPbHmtWwPDTgQSWOybNU3AWoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyHUIb1H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JpB7JnM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92570606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92570606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyHUIb1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JpB7JnM9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B306WWb1942449
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 02:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=; b=QyHUIb1HtNAfJRlj
	k08T6rdbq8crwkh3DtBKe/7m0Yr9K0gPz3y+mPcwkUVMMUPc/MM0B8B1H9n4lSEg
	tPRQ5Z7OY8lWnAyVwusHhbjhn9wAspsO+pZ6FLCMNGxqoFKEWFOSHFiamSHB0cUP
	UYwx/jZFA4EC7SuoAZZpQW8RsiCCHYgs6Km1XW20/F7knYRamQT2XcyT9fWZXOyb
	Q5K2TVwgQGPES9eAuwBXVSjlFWkxfxcwvQ4bC4hmme8dQVzHDwjcb8bZcgmPxHca
	4AWv0qr3o8+6RfkDakmmhqR/UjmeaGNNev6ZI7h/suTe122gFau3BRsrmkX26oh0
	yESlLQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y35pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:12:29 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6798fd97f3aso23875757d50.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796263949; cv=none;
        d=google.com; s=arc-20260327;
        b=EcWv41uVS63TjrvSEIK29LRfZohFHngc3hO/bV8O3yurs68K6UYIj/sYZ2o/S+IO5O
         cY6kLeiLwnDTXYyb3nHPTJWKgn5fGUh7K1y7G6tcIXPgvSowbRlrxxpAaEhibyIdbHqq
         xHfMg2r2uTWoV744LSxi7YMLIa2HidcjjunMBHIj08op0I8Zgsed+nInBXyS1GyCBNVr
         9/bSCZGOeGRs9nCtN02je9bwPCZLlAO94TPc/MLhc2nuej/Zz93VxAvoPUQhqb9XDXB5
         P1T7W9QsbueG0H38jKRwmrDZOoiSpA0dCx4LJDzAwsUO85/l2NTYT+U+kW7xGUTzOsWI
         zD7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        fh=gj3b9J6JtiTjBwI2BEDX1KSh07xELbahA/LeMzbZxNQ=;
        b=quvSzbpAkef6dgfWSuI5SZf2G2OV4UHSexINgMN0DmYtN1rWsPI50ePZnmPXNRlDAo
         H/keVSTQLQaA7gkBkT2ZpigDATvoPAOngWeN2+a/m+lAp48Q09bG0lDB77gIDLS8sw0g
         lNNLY/7T7Q2brir5prRYqcqbVdGcwPhtwO2Irh08zQ0BYtnwVmlsGjaVVQVA++Z64GEm
         9v/ZIbRX/IBqWfy1UZ1KUVE+KNj9GjlRsXSCQeOafdRajNO2PKVtFNNxFJVziCt398jx
         Iw+MuqKpaXCzxEf/alZRRd3A1hv+gP+SUoPknPttWxZzzA/cfFvfxNo8bBdb18G/Q61T
         YxbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796263949; x=1796868749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        b=JpB7JnM9WsIa4zJh0QS7KqeSEDdXpT9pBHUVLlAXZEF1WkXTAvPdsa6/NiO0/qF3ZY
         fDIkz1iODFhQo7PwJkO1u04Izem4VzrRZIZEGP67jrj5tVRbkLynB6RXjtGY3z3vUktt
         5zI433Ws/wLiFvHNO6a92TOzez8YbstMkCFLD53c2Dv+jRjvSAOYz7WTslczHYkFS9v8
         SY+I4m2afsdKAlN7JwvjqO1B4kyFaxVOg8NVdyk4utapA/ODMMkrUgep6UQZ0gRJ0ICd
         jSDwc4UCIGXQukpoyv7pMgEWQ59p3aIi7Q0PPD1t2oMWK+1oMEFGxmFoa/i6pIdZ467L
         ekww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263949; x=1796868749;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GH7m8mP0yVD6yfIxvuRSfTDzlZRm1JEdrjfNJerWFVY=;
        b=gEdJJ1L3aZY/sLy7DW6KdTqlLtwfuYejDH2mvZ8ccY2lTl1cc0LFCAPkDmPoeOHTnf
         YUSPad0LE6ajpux32mQGjKR9kCRfORbsE/FpkOIZnp7wFLKSCU04opGYyhLsh97TcABY
         v3Yudn4g3M1+qsUXAU7SK10/AfJCCwcPi7BCoT00CW2E5O6mMr4UudFXW0sJ5os6voH1
         EPT4oyPscXaOWAFdcDDDAU3idxUUYlaY63cKpJX/IFOW2mCFmWPqDREXHArJB/wVRYZM
         IztMQr2adg64GSzbsDk0Sn87CzUk/5rieQKNwe8+gK0INu4La8MNEBDJw24aci+CJmDo
         Tt+A==
X-Forwarded-Encrypted: i=1; AL+hErHvrDfURmzL9fIm/eKo/E0s9hV3mIt2drDdEsZ8zKPbjDfrF0NAI/GMCJvQj236pUBjTZAvX2VzUWik@vger.kernel.org
X-Gm-Message-State: APuU4Z8eiyhAv7yNBgSE1u82QOyL4vlSzINlDb4kKzkGRSYFQznhnei0
	EZypGm5vZ9NEtY9phTlNd+yDMdECWJAxQDweaQkCjRZ11i3Oq4H9B2cPEvC8IG4isjv9q+m4Rzv
	UIQLnBEfm8INookkf5NR/rR5Md87r79hlbW9P03ilWm1xhr3HpqQjPWS2NP4YmoFCczYYX8+JVL
	j9emGH9YqMqXYZgrzTEZKRtde51yanBn5Kfi7TCEsKnXUOmNI=
X-Gm-Gg: AZFdTZeGskKU4Sx4oo/uCxoHZxvZUls7FykmEO+497jTJvqNeow+6VzhcdBddq5TV3v
	Qo998CCTYcIguTg4YVI8nVS4ZdV/7obLuW3stJ3v6hCvzMykMLj7/qNgHXVPZtyxIsQa0NRN9vh
	+YHu5XKRf07lZbeKvQ+lax1K3Fvoq+f6RuWLpD7HjrHCYwT6nBOGpetj2Pcw==
X-Received: by 2002:a05:690e:4393:b0:67b:fd46:ef9b with SMTP id 956f58d0204a3-67df4425b01mr12434815d50.47.1796263948785;
        Wed, 02 Dec 2026 18:12:28 -0800 (PST)
X-Received: by 2002:a05:690e:4393:b0:67b:fd46:ef9b with SMTP id
 956f58d0204a3-67df4425b01mr12434807d50.47.1796263948276; Wed, 02 Dec 2026
 18:12:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
In-Reply-To: <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:12:17 +0800
X-Gm-Features: Aa3M54qbITj107NxBJClvDbZlARYdydHrhdjT6wFh8F-LsWMNwz7zDkYltfq-Ew
Message-ID: <CAPTcHHTbG+x9eJ4Eq53yDTEr8Ks4vChTDpcL5wdHT39qhkaXrQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: CA5uYjKk4rINRe24yyzaEV6JgJfm0y2t
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b10d00d cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=8W43DKQahw_fqAUFH6gA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX1TW9vUX701BO
 okX7rL3jRdlhs2mowxDvu0yGOUzpxF8EbczhuIkuozDNdbIntD7XXNa4f+CFerWd/tAByuVrMot
 YPeLboLlG0jwCIxo5b0UoToVmhOo6EiOVvpBXSYCfyzIs9c3SCaABVWpqSYjc90/Oq/cndmBHp0
 whBLePvT1Dao4RHXnn897EY1udQxSiPQK0jtUsatOMCagq/hhodEb7BrX+Bub6RxBxBa3F+lHcq
 K6I+74KhYuhTR0Qp0MZQUaXeGEME7+n4b44tr5Nx8nZFIVdcK7R/d8KPf92Kmj9LZoo1/89WthU
 ax4kjayHsirQDbufDFb2pD8da+3zl3vn6/kuARwxsjhYW3/4iORAZFv3f1B6eGSfP+ZuWFAuJk/
 EUD/vgOAoZzjpYr6kWc7m0ebsEz8fLN6k/8XWYFBBCJvKGD8cfRCZ/Hful28SUyeLi+/sRAbMkH
 KNh6eRp4iZxlxj0+nVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX9fzSSOwFJuAD
 /G/l24rGHW4RwpsHjK0djhcHG2WDb1/mzTw6pkf7fJ8vpLhC6E30jkuZ5pF2CCB1aVTSxryOtNQ
 1HoiyFQ3v8laBMI5rv/WMHs80ZX21yA=
X-Proofpoint-GUID: CA5uYjKk4rINRe24yyzaEV6JgJfm0y2t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030008

On Thu, Dec 3, 2026 at 12:28=E2=80=AFAM Srinivas Kandagatla <srini@kernel.o=
rg> wrote:
>
>
>
> On 12/2/26 11:36 AM, Hongmei Xu wrote:
> > Some hardware stores NVMEM cell data in non-contiguous bytes. For
> > example, a MAC address cell may span 7 physical bytes with one byte
> > unused, requiring the driver to skip that byte during readout.
> >
> > The existing 'bits' property can only selects a contiguous range of
> > bits within a cell's declared region. This series adds a 'byte-mask'
> > property to the fixed-cell binding and implements it in the nvmem
> > core, allowing consumers to describe and read cells whose bytes are
> > non-contiguous within the NVMEM device.
>
> This belongs to a custom nvmem layout driver not in the core.
>
> For that reason NAK in the current form.
>
> --srini

OK, will move it out of nvmem/core, implement it as a qualcomm
specific nvmem layout driver.

Regards,
Hongmei Xu

> >
> > An example: assume a MAC address is assembled from efuse registers
> > 0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
> > 0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
> > Map the efuse region as an 8-byte nvmem device and define the cell
> > skipping byte 5:
> >
> >   efuse: efuse@ffff4320 {
> >     compatible =3D "...";
> >     reg =3D <0x0 0xffff4320 0x0 0x8>;
> >     #address-cells =3D <1>;
> >     #size-cells =3D <1>;
> >
> >     nvmem-layout {
> >       compatible =3D "fixed-layout";
> >       #address-cells =3D <1>;
> >       #size-cells =3D <1>;
> >
> >       mac_addr: mac-addr@0 {
> >         reg =3D <0x0 0x6>;
> >         byte-mask =3D <0x5f>;
> >       };
> >     };
> >   };
> >
> >   With byte-mask =3D 0x5f (0101_1111), bytes 0-4 and 6 are selected
> >   (byte 5 is skipped), forming the 6-byte MAC address output.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> > Changes in v4:
> > - Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
> >   MAC address cells using the new byte-mask property
> > - Update cover letter usage example to use nvmem-layout style
> > - Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-spl=
it-macaddr-v3-0-c02177658f66@oss.qualcomm.com
> >
> > Changes in v3:
> > - Align cell->raw_len to word_size in byte-mask branch to avoid false
> >   unaligned error log
> > - Remove redundant nvmem_validate_byte_mask() call from
> >   nvmem_add_cells_from_dt(); validation already happens inside
> >   nvmem_cell_info_to_nvmem_cell_entry_nodup()
> > - Fix DT binding commit message: remove misleading "multiple reg
> >   entries" comparison
> > - Update cover letter description for bits property limitation
> > - Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-spl=
it-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com
> >
> > Changes in v2:
> > - Move nvmem_validate_byte_mask() before the nbits block so byte_mask+n=
bits
> >    is rejected even when nbits is set (mutual exclusion bypass fix).
> >  - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT =
path
> >    so the provider callback can adjust cell info before validation.
> >  - Set cell->raw_len =3D fls(byte_mask) instead of nvmem->size - cell->=
offset,
> >    limiting the physical read to only the bytes needed; avoids large
> >    allocations and read failures on providers with protected trailing r=
egions
> >    (e.g. sec-qfprom).
> >  - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
> >    word-alignment cannot push the read past the device end.
> >  - Zero-fill output bytes beyond the last selected byte with memset.
> >  - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw=
_len
> >    since raw_len is now bounded by fls(byte_mask) <=3D 32.
> > - Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-spl=
it-macaddr-v1-0-138f715f18c1@oss.qualcomm.com
> >
> > ---
> > Hongmei Xu (3):
> >       dt-bindings: nvmem: add byte-mask property for non-contiguous byt=
e selection
> >       nvmem: core: add byte-mask support for non-contiguous cell bytes
> >       arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresse=
s
> >
> >  .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
> >  drivers/nvmem/core.c                               | 95 ++++++++++++++=
++++++--
> >  include/linux/nvmem-provider.h                     |  8 ++
> >  5 files changed, 141 insertions(+), 6 deletions(-)
> > ---
> > base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
> > change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
> >
> > Best regards,
> > --
> > Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >
>
