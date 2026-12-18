Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566053;
	b=NJrTT3nc885mznWT15Fw3b9VNtpOMLZaUjpuhVG9aIzyYjTQnDb7UjcymQfTjN/MLpCA
	 DdWeYuYyNtG43K7UqJYz2pGQK1st6OtOq/gyWZF/bGur5gVIujMNMDv7Zcf/m+RlLrInG
	 Z6W4R8ZQ115Luqk9SEcTV4Xs+JlWtHjYNfEzomoPETvXwNZPDNmlyp8xqR6FYn6SE5jp+
	 su1goQs6QatL4zgKHusxQOWNOWE/gtN0u8n7F0Go3k8dNLZv2nrV2e4v3aQvr8uZUIdpX
	 DvPGI2y+4SQU6W4XC7yn/z6VF5EmXfx7B2R8Uwpelvud/VyAcxcvtyEwO9RUiiNZh+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
	b=1NeBj5adgpdRUTgT2qe0kzZxlwf+atLoEus1D3/gD9xGrsb6iri+wYnbw6WVyUINNGl7
	 D1MAg7olvmM3Y4SgXfNJDq03FRkezSJjDqRE14/XOZaI8rejfoVwtwCbsmm99/38qX4RJ
	 hBvhGo27vy0BFJVXPP9palKcFW+g+rIjCYZsFvu5kezRfbWQOGCSEG4Av0v29pdPZdhSf
	 t9CtcKSQ7tkfJtHAT5LFqKs1OqbS9HjGAIKg+IE6CveRRa2YIaiYR/aPxPK+GyL1bTXXl
	 2N3LXfuynV12EZGRr7S9BVvXUiblwg30Vw/gP9hGsLU2OKrYBzL8hbMVCp1pje659kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5hTwVQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVUo2Lop;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E74606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5hTwVQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVUo2Lop
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bICj1313388
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=; b=J5hTwVQe2O6uVnE6
	RB8PvCMw7pm1htFLq3Gpy9r7AH2bWAdnSJhjBh/ZqBpMq9jfmKbacrKoG7gknfgQ
	rRERyWsIfVQGc0awKxdMVrO8U4MGMKtLK+rvSF12jZIzTaGmdNABNABgpkAbF3Zl
	AU6yztpaU3Huoi7nfTnd1nGpk3JF4PM06aa5qCyN52+IhV0O1o97cOBwcDQ8I6DM
	zhS3bAUJ9gYzBlRuJm2xl7evKUn401x+hCgzQpY+MNPElYTmdMZwZgpEqAhWYO9B
	EJla70+pni9cVF+aTRRKvOa1vW262Inph2lJaAXpJp7mx3ulCfZEY6OA9D1dVuPc
	PEB9Rg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6aymj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:54:11 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7a4893c99so20066857b3.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566051; cv=none;
        d=google.com; s=arc-20260327;
        b=dkT8l/AMfRk1G5rwOpoLZfayvtwzhDn8q88E7pfz336rNi8ucb0jg7OM7xtcv8iR6P
         tU5+USkgAfjl+8thOEua2HLdDAKGNbDC98NTZG77w97IHNH5cIFCN9MBPle6prD4Mh+1
         FwCkb04vEam3Z19UZ2CC7wkWHFtzaNQEcu8tL5ksYHf0N2IXEUVlryAEzy3lQXmpoNBj
         V4typvSsjW46TSCPFugJlPk0MZAU2n9K4MPgSRIYdyY7h5DPCch6SUng1aVnlPOyP84E
         3W7/QS7ylmEqdlzjCcvJS5QC13aHEOp55cjps6BL9oxg7PuvJLFAaM7H4NJGQioMjyc6
         PzdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=FIfbVyo9eVl5Obm5Nh6ocPBBEUEmv/gQGjvq0nv2L3njsFu4FeDxUJI1MAps6j4TNH
         yJKrutfjmm/YVjqT/H749mEI8kDU7qb1XS/mn5OX/t6PY5Y2dT40U0RLcf02wfC+pW7Q
         O7DkcLnxX5NbcQdMgA5BtsKK0LzkHcnd47tPim3c4WrK7dxYFmbFVQF+9qRVxsQljW38
         u8tEqoPQ/elAFebY+nJgZFigoZFM3KE/VPE+fOp+iIZjXm+6t8mlST8cLQT9LwgpO4X2
         28t7DnrrkbSQZTtyiG5fT/cq1gmGSEOHeOktoPshmX9ltIJkux6sYMbdNJ2amKxNWS+1
         +QuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797566051; x=1798170851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        b=MVUo2Lop7oUU/RpSyo+RK5qFF8A/fWzk1D2PAWZqMU2HH8p1IthgxaYiB+q17I8ZcG
         HcfGWLnXHDv+zFKhwsnqfKUBv7njE2jRxFZ2IN7ahwryg3sOoNnuNYuRAkAOb3n+2UkX
         snDhtXGkxptNfS1HFqRyr0OXGZ2KOrfeiw6LG5QvnpNovOCdi0G7cKMCNmR5Da2uJ8To
         xYxaEaI0Fn89mnov0a3qzEp9sW6ocM9NNxpnNZlGL6yUdbTkbw+fPr0e6rGO8+NgNVKG
         K68B+Mb2jtpiQsyoIW6B0UEuvgf7GoEL6e1u8sFX9iOjNEz+lzlzT61lxAbPqqi2UlGR
         LItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566051; x=1798170851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6ifeJV1UkOrvQvFbGPvFKsBlzgg2H65pimqB+N2eaw=;
        b=hil0BR4Xd4NVdFntP3grQikYhH+JgghXIOHBqV4DI+/ySzS5SZJrdtJJoSsChYZsnW
         hnb6zgPt+2kG0qxaletIl5w9Smrl/zqQ9eYDot12jGptJrK6TrF1URBSzFN8Bq8Lw6uh
         OP/1CmbcgZ02ooEs+0fbIP+U44frO4OP0UO4lbbwD1nQOpCrQO6toWFBASQFw6Zpwf47
         ufLejKYEU7wa85/8KGHmeNcII6ve0OapFrqqU16iOWtwvtOLKA6LI3KAJmWBBLac3QKy
         BBKy1dguDR47HZNKkSc+WuIJ63GKnKN9vgz+5x6qeqxlQhR+yxxRa16swL3eVC5/WKNr
         DUiw==
X-Gm-Message-State: AB4q+uF+H7J1PMbLg3CCjVdmpCqA9Y7VEcWHue+NeZVz56n5hzy46+Io
	m0y3gx9JZSp/P+sr7NbcVylxDTksPToE/ACYzKrN6Ff4/0erlGCnyN2yyxl004jhb06ZDIWo4fa
	Ze8y1SRul6E9PoRfspW84cIVJ4LJVDs1WxGmuUl+VtJeCboancXdNXEq3Gp60BiHBlB3S/Y5ME+
	wrlHcPVw/cWvH6UxCmUnJiqTMq9Am6hhVZxTGBNtk=
X-Gm-Gg: AZFdTZfKvEmXiu1AKEMzNXCx2/iQ0r+nJVKv/X2L6GF3O896AUQwjcsSjD6CzbOLdvc
	ouXF7TYwST8NULrg/X9aLB91++KsPbp6d5YWvU1GcxpzbUCnODO+610Ruq0GXSt2hYuFYgeDkZ/
	HUmwUJI8Itgf+LyqlSHBrB9DYwgv6xhdDBjrSH4VtLSgvjnH4D8KZJjqQSOtuXVcb8rBuG
X-Received: by 2002:a05:690c:a84d:10b0:8b5:6339:20d9 with SMTP id 00721157ae682-8b7f3b2eb50mr2617897b3.40.1797566050774;
        Thu, 17 Dec 2026 19:54:10 -0800 (PST)
X-Received: by 2002:a05:690c:a84d:10b0:8b5:6339:20d9 with SMTP id
 00721157ae682-8b7f3b2eb50mr2617797b3.40.1797566049984; Thu, 17 Dec 2026
 19:54:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-2-fe594aaa9653@oss.qualcomm.com>
 <sashiko-outbox-274825@kernel.org>
In-Reply-To: <sashiko-outbox-274825@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:53:59 +0800
X-Gm-Features: Aa3M54punxZXWyZMbgTV4WfvsPGupLECGkEZKMsFu60GgC_cQ5YJ3wdAD0N6oKM
Message-ID: <CAPTcHHQBj4ryO-XNzp7jzq5Xym3nn-gc8cmhT-mtuJeTqvfWWA@mail.gmail.com>
Subject: Re: [PATCH v8 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX+dfxbuNqS3B9
 va/7qsdSH9lPHkydovG5Xh2uznb3KZHvmivFXS37Kd3z59ChY2qhYIp2n19hDNqP60ytzI7NA79
 WrGF45p8lRWjo2UHUvlJ6Y8XSQFFXmfOUszvGmWSFpaAi+BtqCyZTBGrgZsxWm6e/XfUapYTsqV
 YghGfCP1PD+hvsBnco+v+fcv3Gnj10e0TxH4faojTboeIe6BWxsvAroIp0MvVHmSAw3FkvxGfKb
 i03/Q+MEUYvGbl9K92nN1fEfnG3Ro9vnMCrAzRq4OCaqAyC51Db9TL8yNx501r774HQQAm64iUw
 oGvDVP35l8I6H0W8HvCgvJCmroNdM8/ycbcRJEAFIta1oHQmkDs0oOoSZt5ZmzhpFDEm69rCuRU
 +XEXg93RwsshSbTTsDncNFlmIdn5jTL22OuPLXzb8WSH2SAIoiTiwaJNGwhAcS3Nrj47EPzwKJ3
 c0krWMKttyj+mpnWp8Q==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24ae63 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=U9CEb8kDdTbB_b4XC8gA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX1uk4iOD22/c+
 ptFwbrYBTeADcb4VC2vCGxWtWvPuV1BMn3jLR/4M0/eimTpi84r4x7AT3Wq9yakQO0wjs1EbyRP
 vGP2mXUMoU5tHHs13yCU8m63c152lpc=
X-Proofpoint-ORIG-GUID: XcFisQda8vZ1z19v4FPvffs0xPiC4DVG
X-Proofpoint-GUID: XcFisQda8vZ1z19v4FPvffs0xPiC4DVG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180015

On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
>   module unload
> - [Medium] nvmem: qcom-eui48-addr: legacy cell coexistence breaks sysfs
>   and defers probes
> - [Medium] nvmem: qcom-eui48-addr: malformed double-@ sysfs names and
>   label EEXIST risk
> - [Medium] nvmem: TOCTOU and unchecked reads in qcom_eui48_parse_child()
> - [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
>   DT ABI split
> --
>
> commit 4802401a0668e36123b7b7e10d85c471df5e4ea9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm EUI-48 address layout driver
>
> This commit adds an NVMEM layout driver that reads 6-byte EUI-48
> addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
> to select and compact physical bytes from 4-byte-aligned reads.
>
> > diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kcon=
fig
> > index 5e586dfebe47b..75b068e9f4bb8 100644
> > --- a/drivers/nvmem/layouts/Kconfig
> > +++ b/drivers/nvmem/layouts/Kconfig
> > @@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
> >
> >         If unsure, say N.
> >
> > +config NVMEM_LAYOUT_QCOM_EUI48_ADDR
> > +     tristate "Qualcomm EUI-48 address layout"
>
> [Severity: High]
> Can unloading qcom-eui48-addr as a module leave dangling
> read_post_process pointers on the parent NVMEM device?
>
> qcom_eui48_parse_child() installs qcom_eui48_post_process on each cell
> in nvmem->cells, while nvmem_layout_unregister() in drivers/nvmem/core.c
> is an empty stub and nvmem_cell_attr_read() does not pin the layout
> module.
>
> Once transient DT consumers drop their cell references, rmmod succeeds
> and any read of the world-readable sysfs cell file on qfprom jumps into
> freed module text via __nvmem_cell_read() (use-after-free).
>
> Reloading or rebinding also appends duplicate cells (leaking device_node
> refs) while nvmem_find_cell_entry_by_node() still returns the stale
> entry, and a mid-loop nvmem_add_one_cell() failure leaves partial cells
> behind.
>
> Should this option be bool until the NVMEM core pins or tears down
> layout cells?
>
As commented in v7: this is pre-existing nvmem framework issue which
also valid for U-Boot env=E3=80=81ONIE TLV=E3=80=81SL28 VPD drivers. If thi=
s need to
fix, better to fix it in nvmem core rather than change this driver to
bool which mis-align with other drivers.


> [ ... ]
>
> > diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/la=
youts/qcom-eui48-addr.c
> > new file mode 100644
> > index 0000000000000..56dd8d3ee440e
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
> > @@ -0,0 +1,233 @@
>
> [ ... ]
>
> > + * Plain fixed cells (chip IDs, calibration data, etc.) that do not ne=
ed
> > + * byte-selection belong directly under the NVMEM device node alongsid=
e the
> > + * nvmem-layout node; the NVMEM core handles them via add_legacy_fixed=
_of_cells.
>
> [Severity: Medium]
> Does mixing direct-child legacy fixed cells with this layout break sysfs
> population and defer unrelated consumers?
>
> When qcom-eui48-addr loads as a module after qfprom probes,
> nvmem_register() populates sysfs for the legacy cells and sets
> nvmem->sysfs_cells_populated, causing the later
> nvmem_populate_sysfs_cells() call to skip all EUI-48 cells.
>
> Whenever the layout driver is unbound, disabled, or fails to probe,
> of_nvmem_cell_get() -> nvmem_layout_module_get_optional() returns
> -EPROBE_DEFER even for consumers of the legacy cells.  Direct-child
> legacy cells are also deprecated per nvmem-deprecated-cells.yaml.
>
Mixed cell support will be deprecated, will post v9. Detail
explaination is posted in comment of v8[1].

> [ ... ]
>
> > +     if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_L=
ONG) {
> > +             dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer =
packing on %u-bit kernel\n",
> > +                     child, byte_mask, BITS_PER_LONG);
> > +             return -EINVAL;
> > +     }
>
> [Severity: Low]
> Does packing byte_mask and byte_shift into info->priv split the DT ABI
> between 32-bit and 64-bit kernels?
>
> The qcom,eui-48-addr.yaml binding defines qcom,byte-mask as a full
> uint32 without a 30-bit cap, so a binding-valid mask with bit 30 or 31
> set probes on 64-bit kernels but fails with -EINVAL on 32-bit kernels.
>
> [ ... ]
>
> > +static void qcom_eui48_parse_child(struct device_node *child,
> > +                                struct nvmem_cell_info *info)
> > +{
> > +     const char *label;
> > +     u32 reg[2];
> > +     u32 byte_mask;
> > +     u32 byte_shift;
> > +
> > +     of_property_read_u32_array(child, "reg", reg, 2);
> > +     of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
>
> [Severity: Medium]
> Can a concurrent DT update between the two loops in
> qcom_eui48_add_cells() leave reg[] and byte_mask uninitialized or
> bypass pass-1 validation?
>
> of_get_next_child() drops devtree_lock on each step, so under
> CONFIG_OF_DYNAMIC a changeset can add a child or alter properties
> between the validation pass and the registration pass:
>
> CPU0 (probe)                      CPU1 (OF_DYNAMIC changeset)
> qcom_eui48_add_cells()
>   for_each_child_of_node()
>     qcom_eui48_validate_child()
>                                   of_changeset_apply()
>                                     remove/modify reg or byte-mask
>   for_each_child_of_node()
>     qcom_eui48_parse_child()
>       of_property_read_u32*()     <-- error ignored, stack uninitialized
>
> of_property_read_variable_u32_array() leaves out_values untouched on
> error, so ignoring its return value computes info->offset and
> info->raw_len from uninitialized stack data or unvalidated values,
> allowing out-of-bounds MMIO reads in qfprom_reg_read().
>
> Validating and parsing each child once into a temporary array before
> registering would eliminate both the TOCTOU window and the unchecked
> re-reads.
>
This concern is answered in v7.

> > +     info->np =3D of_node_get(child);
> > +     if (!of_property_read_string(child, "label", &label))
> > +             info->name =3D label;
> > +     else
> > +             info->name =3D kbasename(of_node_full_name(child));
> > +
> > +     byte_shift              =3D reg[0] % QCOM_QFPROM_WORD_SIZE;
> > +     info->offset            =3D reg[0] - byte_shift;
>
> [Severity: Medium]
> Does falling back to kbasename(of_node_full_name(child)) produce
> malformed sysfs cell names with doubled @unit-address suffixes?
>
> On FDT, np->full_name keeps @unit-address and
> nvmem_populate_sysfs_cells() appends "@%x,%x", yielding names like
> eth0-mac@0,0@0,0 that violate sysfs-nvmem-cells (nvmem_add_cells_from_dt(=
)
> uses "%pOFn").  Using of_node_full_name() as ABI is also undocumented.
>
> "label" is also undocumented in the binding, and aligning info->offset
> down to 4 bytes with bit_offset 0 lets two cells sharing a word and
> label collide in sysfs with -EEXIST, causing nvmem_layout_register() to
> call nvmem_device_remove_all_cells() and wipe all cells on the device.
>
Both full name retrieve and "lable" will be deprecated. Detail
explaination is posted in comment of v8[1].

pw-bot: cr

Best Regards,
Hongmei Xu
