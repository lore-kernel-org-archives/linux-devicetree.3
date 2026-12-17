Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497594;
	b=2PQ2Auz2RZxuRbe+9bwhGFJhYJhT88gbRAYxYQtb5pdlbl3R1dQnJl+kzrl7nhPNe6qu
	 a5iZrzZJ+n4s/7hpMkXowOqrwf0//68TNpWzEPWRhh777v6QvreZStEXmugJgS6wYc3Sx
	 Zt21ARPbUsVvvJr0SgRTgAnyz1JKdGgWnEAYFLaic1E2adzM0EWsO25pPMrfTFpAqxdk8
	 VcPjjypa40jejm9Hb7dw/2Ly/2fc0wW8Wg5XuB8zK943CahY1PgW/r+XmzA2W6LUpx1Is
	 Xg3xKgS0/Y3tiEjXvIIsB5mX62Y8RVBayRHWCe0Va0AP0Q/rZEqB+vHofyjVE26Ml8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
	b=mujCRUf29QjtqwoTTjqbT/lgVCpmeZ5cEG9gYx83dKAfH6eYe46GbTYkWfcuKRe6K1bH
	 7l//8vJ42AlKsHMrWG0HNGKLgr5InhaCSK6Le6MkNAm4kkBl40ABZi7oJ8RhSdyM1ZwQx
	 A3OHQ++CfJuzm7t7Jh/kBK3D1/Ny80cf7QlRi+wisQ3cjG60usIcWKGrL9jPN0OGyq0t7
	 qtUooVRqlFrbrEba96bOLLrb65l460LNamrbqpbp53wkBBna/pA59cWSgAqYbNjr5Go23
	 PSDg2Ca67u1cL5XKCgHgvqDEBQ2r7o3Z18odc/Rrx9YFI9+un3XQCNrmjp4xtejfMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F7E606A683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F7E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2FZ4071292
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=; b=ZqIYVxE2qYKPrxkD
	QPaVczREuzn/39bSAu+FNg9v/bz/pLmVjHhdk2lhyij7bF/ry2CENTpaduzZ7PJ0
	MwHNjU8+wiP7JsIlbW2smQx4nQxvZy5OGUWujTgWUpgbOpbkU2UG2nUQ8QFUwAto
	ZSo1pEHdtED+CXLQbFNyCVcOWxFyr6XbO9xOVCY5CSojLTksH0drcWwxueBeL07G
	d5AKpfbmS8+u3M7AGcytBY6mTq+fMvzoC5MQRtw3vvuq5iOPqnHxiU6zpnF1nkc8
	+53gUlpp55/5WXgTsSBdH2SPxyPfNHK4wtNnBzzXt7rPH336kESAPkf1FtD1f+aY
	5CS9iA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h45j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:53:12 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so555729a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497592; x=1798102392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=kYxUOIVjZ3oqOLYn+MnHlI3rbqAvOd+fpPnSxN8qpnTLZo7UWlcLRQVeAazoWbkQ23
         4H+LL8xPWQzK1GIVSAoZLYghrQH04kzdYUoSsRIY8gfWnatB75PtQ5AQ4VO0lmnrOiU3
         wegn6UVrA09p9xUhadyoCnnlxXjFCgGoJ6+9M6tE3kuiU7mt4uDoi29VxAuDOijah5Z9
         8b9HZEKsGEcvv7oEyTLaOF5tf8Boi2fxpC+ZK+QAt8Lj06QbNoyyknYdfs/MV1FbEDip
         9jxqFChPlj941J8tsD6METtVDD2xqZ5chLAyeXeSbXyVZ49tDB06o68QsXQnYmyyOXSA
         hF0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497592; x=1798102392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=Pc6hYtF3hB3dkDhSGNIimA9TrJlCfowFacc4VGEGMbpAbXW8kOaTMY3gNJrc31YmNi
         KSUhzCSgwUusiRC1t5xu6aZr2Oi7tuMZ8Dt1LepEq3dezhW0X0d9eOdlAxoZpy3VGxlJ
         WSuiNfgzF8a8sGY+485AZAEJp3PdpjiFY38bofEwybqzeTnq9xomHbrJASngv2K3Mu+6
         q1J+hwYI+sNn69Qfa45Se6iwoQuglSdRI3WZOP41G1R2oLl1xD6XPMeB0CiKaslk+Wcm
         hrIG1aMeS456kswVYp4sag/kJxMNVEGGoKdCYezBO/eBYMR5yrHqkg99xGa5JZ8QfRlg
         mZig==
X-Forwarded-Encrypted: i=1; AL+hErGkRQD3H69/Xmr9t7FOZKjXreCv7zxO7Wi3DbyVOmUsOb3UREo2m5pWFx2GBw0dqzxlhd/BJfz8tJ/u@vger.kernel.org
X-Gm-Message-State: AB4q+uH9YPY47s6jhqHjG4UYAZ/OXm//rX1dBKAR2fF2VnHKGOGKyyv1
	o+6b3BSrp9YjfAzoyxeOCgJN4c0qA0RAw3iHTIR9bRaqY3e+zhq8bmoc6qgYx4kDMElvWJkBCwi
	+vNShLfMqwYBDb+TWLJifdQCPmTOf27d2P8MT4SAF/ar22llHWVPppAVT7ie0C80z
X-Gm-Gg: AZFdTZdQEJuFolsjg4xjUZ3cvJWJMP08lAxcmQynr2xx4NBV3LdTcbOFZdqZ0A+Amxv
	9wGPBxZoPi2K6FimUc5nMU1Rz6XQwtQBgtm/0yGnKbawaMr1Rnd672AIKcadMrZklwaKd1zTnWZ
	s/q9Hy3oB1D+SpwLxUOu0lRmX5o3mLRpbr4a18Khul+8HTDe2D6qliJzKJ3qvuoTr8eHkC5Eb4E
	7mmtKilzmNXHjbUJ1LQc8HiTtm6gt4mU1fW6Flc+me0CkawRb3IJHZyayfmtYtHdIGN7JsPTbWl
	UeyA94rU1NGfzCd8c0OScvi0I0V//Z6MyT1IwuP0Gmdj6nfMUhupOO1cEM6+SJLruyZFLHrJmNX
	4Ls6tA9qA4MW3nOrWdb7cwSQWjjtC5g+HIQR5ZHTj5i3WDZrGj4itO5Rfe9umwdLZpEDMNXHvkE
	/dSmImUcKUixipE2qk
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676506a91.0.1797497592026;
        Thu, 17 Dec 2026 00:53:12 -0800 (PST)
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676484a91.0.1797497591415;
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5768387a91.1.2026.12.17.00.53.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Message-ID: <0f6779ac-c137-47a1-a154-1fe03fe2364f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:23:05 +0530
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
Subject: Re: [PATCH RESEND 2/2] PCI: of: Avoid config reads for disabled
 bridge nodes
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX1qe4U4nODVOR
 0+taY6i312ijO2SHTkdXl0DEnB3ZFVeXa3JNlreyLtQEumNeZdjhStaKpZBvYVoCNaXuAAr1u3k
 nGTKyCGf/9lLXVH6Q+W5d1UW2nA55Q5zm8ixE9wzs0f21QdOrr67yGnCXFTM9It3N1hINH2zjqh
 vISrZ7O399wit9P6obRB7zhHtuiWXhajLWk249cIUr3qXEdrNX17C1PhrXtXIkkiWg7NemYHnZi
 sFqj3sTOMOFkEGrVVPEmQlTu+bMeTHFDgxblMxNBh5yk+iAltP+UgBvfVnyuziKFBMpyVqOenFT
 Xp+nC8N3n82KomYAXYDoXuuAGepcJa2tRofgUSsjh46Gfg84Y0N0OMYSGbyqG3gYeKahXs6SgY9
 o1Y3p6g1H8F2OIKDQ7BeCMGeW1aj5LDKmni+LmSn5VBlmDieRwpSdpTK8JP/Pvd2bHxsdAG/i9E
 P0AsLCpnWI0T++1gkzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX1Ybe9BvdQGwZ
 l6SZCdpTdN53OAyX9rrT647Th3UdTheeTwvNgarPGmuby/ZIj5dSw0OKNa9twOKqEGqQtCto3Jw
 iQRQXUSUtmo4aQm+YHFm6D+TulLw26o=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23a2f8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=jHdlevJQDPwDMGolqikA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: awpEuUDGdfZrAhXWPKlyQcc4nvY7Hryc
X-Proofpoint-GUID: awpEuUDGdfZrAhXWPKlyQcc4nvY7Hryc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> The TC9563 PCI power-control driver powers off external downstream ports
> whose device tree nodes have status = "disabled". On the Radxa Dragon Q8B,
> reading the Vendor ID of one of these powered-off port functions during
> PCI enumeration raises an Arm SError and prevents the board from booting.
>
> A Configuration Read request to an unavailable port receives no
> completion and results in a Completion Timeout. The PCIe Root Complex
> reports that timeout as an AXI bus error, which triggers an SError on the
> CPU. The link between the Root Port and the switch upstream port remains
> up, so blocking config accesses only when the Root Port link is down
> does not prevent these accesses.
>
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") kept disabled PCI functions discoverable so that PCI
> fixups could still run, while suppressing driver binding later. Preserve
> that behavior for endpoint functions.
>
> For an unavailable device tree node with device_type = "pci", skip the
> Vendor ID read and return a PCI error response without accessing config
> space. This prevents enumeration of the disabled bridge and its
> subordinate bus. Perform the check in the generic PCI enumeration path
> because probing unavailable bridges is not specific to Qualcomm hosts.
>
> Functions without a device tree node and disabled endpoint functions
> remain discoverable.
>
> Link: https://lore.kernel.org/all/fsrr5xg4plfknfcvv5co4ciklz5pywa5bbfxbthwsnjevysr5v@myghuxblnend/
> Link: https://lore.kernel.org/all/r22to3joold7ugzwolni4qahyumcekbyugrl2bms3xmiysqtgo@hu5s3dnyqwsj/
> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Tested-by: Daniele Briguglio <hello@superkali.me>
> Signed-off-by: Xilin Wu <sophon@radxa.com>
Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/pci/of.c    | 23 +++++++++++++++++++++++
>  drivers/pci/pci.h   |  5 +++++
>  drivers/pci/probe.c |  5 +++++
>  3 files changed, 33 insertions(+)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 9e82c79be3d8..37e9062065d7 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -46,6 +46,29 @@ int pci_set_of_node(struct pci_dev *dev)
>  	return 0;
>  }
>  
> +/**
> + * pci_of_device_skip_config_read - check whether to skip probing a PCI device
> + * @bus: PCI bus to scan
> + * @devfn: device/function number to check
> + *
> + * Return: true only when firmware explicitly describes an unavailable PCI
> + * bridge/port node. Disabled endpoints remain discoverable so fixups still run,
> + * while driver binding is suppressed later in pci_bus_add_device().
> + */
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	if (!bus->dev.of_node)
> +		return false;
> +
> +	struct device_node *node __free(device_node) =
> +		of_pci_find_child_device(bus->dev.of_node, devfn);
> +
> +	if (!node || of_device_is_available(node))
> +		return false;
> +
> +	return of_node_is_type(node, "pci");
> +}
> +
>  void pci_release_of_node(struct pci_dev *dev)
>  {
>  	of_node_put(dev->dev.of_node);
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddddc2..7cb1d04d947d 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -1244,6 +1244,7 @@ u32 of_pci_get_slot_power_limit(struct device_node *node,
>  				u8 *slot_power_limit_scale);
>  bool of_pci_preserve_config(struct device_node *node);
>  int pci_set_of_node(struct pci_dev *dev);
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn);
>  void pci_release_of_node(struct pci_dev *dev);
>  void pci_set_bus_of_node(struct pci_bus *bus);
>  void pci_release_bus_of_node(struct pci_bus *bus);
> @@ -1284,6 +1285,10 @@ static inline bool of_pci_preserve_config(struct device_node *node)
>  }
>  
>  static inline int pci_set_of_node(struct pci_dev *dev) { return 0; }
> +static inline bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	return false;
> +}
>  static inline void pci_release_of_node(struct pci_dev *dev) { }
>  static inline void pci_set_bus_of_node(struct pci_bus *bus) { }
>  static inline void pci_release_bus_of_node(struct pci_bus *bus) { }
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 27008e2ea5af..ce29bf78a6f7 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2586,6 +2586,11 @@ bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  				int timeout)
>  {
> +	if (pci_of_device_skip_config_read(bus, devfn)) {
> +		PCI_SET_ERROR_RESPONSE(l);
> +		return false;
> +	}
> +
>  	return pci_bus_generic_read_dev_vendor_id(bus, devfn, l, timeout);
>  }
>  EXPORT_SYMBOL(pci_bus_read_dev_vendor_id);
>

