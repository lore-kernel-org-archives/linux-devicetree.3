Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106452;
	b=FXHt5WFSHcmTLti+wuC2BcoFyHN9eGKhmRUizdDsiMuUrCo3cnmS91RwS3IqA1ZT45IV
	 dXYYfiaLgoB6mdkLnWBPY2lj2xUutYgy2GU3aDiSAjatNebKqBmuWMivnDWcXILiOUhbP
	 GyNx5KVpwQfdqGc0DCyMMKkZcw1lqs3y20QtmwDjbcQ1AA+nksvu+D49FhiwlJi+g/Vpb
	 tyNBilKQI7AlwaXpslUJukdY0Wtw6Lr+0TJQ072zxcT4iD7vUQHWKBj8gSalwPYuxWFX7
	 M4BXjj5crd0oqQak8zvVQPHPO9J0th9UnBGRLt5FuSvhU3rGMXTK7XN7skKvfx+1w9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
	b=ZKmOa4f7hRb0zToDDHoJlrU2AGLEdoEomZ2pU90P2USKi0CEX7XrD0zzpsUm49sIFaVB
	 nW2YdAZ1H6b4evFmqBYog3iCLpmLUBtBUjk2WI/SOvUQhuYSi0MH6jQi56ByTZUQd/sGQ
	 1930M+rV0/dmnD0TvAQb7QH8uX9i/kTDTGP1Huk72y2QssWMJLV3gvPyslLsXX4/Bnn5+
	 fK6Dk+24dxydAe9tEkvraMz7zkvsl9pmRoyh+vkwRcEfI/HP2TvTDf/Jicx0lo4JCm6Dj
	 GSJxhLufZ/VMxDTotBZNFc79rfVn8LxsCaEiUUtXXNE3dyb4tbMHhr02Zxvb1X6JTSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2zM0uRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60E2606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2zM0uRV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93e7v143077
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=; b=ka2uPxKoWkP6TN8q
	QsYw5VZsSlganmvxXvs5J7Gy6TmjEK5V/nlJwqeTGMA5SU9IumcGXtcZxfJDdcFc
	dCb7PheD4p+KYBHS1iB80+N1MsV/CW9Vf3HnMlkLXXAypvbpv4f555prim32TuWB
	S1JjGjoAvPdfyE/1X5kB0js+8SlgNxZrteM+Tba4H7sXqbSDEEMdEw1yJBuCIcUd
	DIT4VCtwzgcvu3Je+Z8cvxv8qPAQr4BrjfMuFIrhpUYOcQCNYYUveGo4DZ/htBPY
	i9WwOLNp4MZuLvobG/iv+X1ZIHvw3UVz1qF2msQ7pGWJDB9lR3Fen+5LbElrzFWx
	Y4m4tA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2j9p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:00:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so2751836eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798106450; cv=none;
        d=google.com; s=arc-20260327;
        b=JK6g1U0JF2ignb9bugBCEV8nmtHpmAwPKIb8MeMujqQNJ6g8iETBhNokKXEe5f2O/l
         DUwRFoZcZjASQkFmO6wpDVzmJu5vBRIH9yLIpWRo7bUGMMYCxTHnqI19HjzYoxkH1c2U
         JiO4Fq6ljjIvYHVha90W2mmxDvfUxOKZQOC5Q8sE/snvocyb9wA+LW4yhTowbXyV9Spe
         qwrdUee9bH0kCSmkgKdRoxTXFhaEVCbBCLh1BvWoUSGQYgjllCzZdg3o155MwnB6mKyl
         Nh94pEU8YHNzhr6bqwBI8z+QA/9PcJ2OKKVs5e0XorHHBql5v+i3G+Zw2vVyDIAhqUqG
         4uJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        fh=CPbgTSAvncIPmmjIlejfHHfN2iSsKWengxS0bDnYZ6w=;
        b=YytW9ziSzgJSJbzuYdRlN2J7O1umzdfZeKV6rhGeJbPiJpXvz3HLlMBaF0AVVRCQFw
         QEwGb82InvvnwNlyyFQ0gE/q18WK63HlsJAuQr9LMDJ6IXxden3xJe/8EsvySxn7g5KE
         Gm/6t2KKfClO5w77LY2twnHhIvQe3jzfo3EZH6S8oIsfnv+47McZ5lGrsD2LT4aS4FKZ
         BzggBNCIhm3Hh7gQgqijmmzR57qFvBt0ILbNL3HCd/wE8EBOaJh7Nopx7SJYGJAoPeWf
         p676qVxO7vEW+gPLdqM6dE+KdREGn28evos7vwVcoEtpegvPTV42P0s3A9CJgrQHkY98
         1ERw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106450; x=1798711250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=I2zM0uRV1n+3W6sLAzBeCXgtUXxzXg/BiQgkQvW5iWQOYocowL4Hea6hiba2bccV5J
         3XxW7Ej7U2mBxs5amyebSqJTk8giXOefvTxdhRGuTSjoEZtfHpcbRt7YqsSdl2r6enHF
         6X2LK4cOXbrf1+L5OoOP5FlenUPPQyLOjdatHOX1epEZxPDhNThuClUWa3ydHhS5Ja8B
         0y9SiAnZT2GhpOsFPO3I7BT+Kgh1fIsw8vINrX6wNfL8lWiLxRySaaI0vieJyY0HKu6Z
         +Ejy6HXZIqi2NeRaO1z/0OtkZ7AOwjdzq5bZ6l1GXGRfdIWuGCv8Q1OMliz26zXqtTHF
         ZGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106450; x=1798711250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=tg6xA290Fa1b48ukO8wR3upb9ES+o4LndaYFLOPElVtOoemYpcY9K68tSWZlERpncc
         DX6Spt+DCkKi0JOvhMQT6yQ4/9fiQ8UGP7Cc1KeekUK4A9HXyWO8ARDRL9nfLbAyt2Ba
         RZnRB/tTDe9mFJ4o12UxHNWV/fi/WRkyUscWcXCjrwjAoSQpTKJ2+2LzTcJQ8p689xBZ
         DsK/d+nABJZCF+8i5sQel4KCgclvq9iRiBUArKXjtj4MMtj0LujGQg+Q7cF7BKykpbN8
         7CP+ioKmv1jhSfe50VvaRBg5lH5HgiA7NQSBcZtGWhP5dUnvyrE3zPd180J2+fCT3XBU
         6fDg==
X-Forwarded-Encrypted: i=1; AL+hErG2pcUadbYWiK7UTsdKKkBTIqm+qq5d9OrB9y8HSg6iWesHc7gZL9TBE4XvXiBW1qhgIP/W+sQdG7ES@vger.kernel.org
X-Gm-Message-State: AB4q+uEcM5JBsSkXXw+O0sHSudvYY2Rtm3hU2HTFYCzM8tmAsiMHvGgn
	KvBIfDyoF1/dYMJYcodEDAgLO06OlS5efcTUhKI4NJUo5RnqoCekTUI2Yv6Tsdo3FiOHiJnX5qs
	/65iJgrqTMKh7XS0rwG4TCSnMBeM4weGQWr5X/8dxuLSjlkqNXgFcZuwmCc5MhdB84A62WAFmqz
	vyZkuFJHb2LRvrS2lgWSZXO171u5KUShGUsFlPKCA=
X-Gm-Gg: AZFdTZfVmWvwO3NbPxVzgBN3lAuZibgR7+jJjt0pfHgXhITgIlv1rVmOnYwpqNAuVB+
	YqXkVqFpVyqOcGo7e7LsE7JgA0KlNbHfhL12uF2UsX0D/hDu4PTn2fEi98k3WzuexlJtwYRLzW8
	r4MlqSUEBV6iPTGPQ5UJW2LzaYf5ec7R55DKK+AcjMFltOGiNjI8rBllzZbFsRu8A9zw==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr3573470eec.23.1798106449491;
        Thu, 24 Dec 2026 02:00:49 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id
 5a478bee46e88-38d19f9e351mr3573428eec.23.1798106448737; Thu, 24 Dec 2026
 02:00:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com> <sashiko-outbox-287152@kernel.org>
In-Reply-To: <sashiko-outbox-287152@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:00:35 +0800
X-Gm-Features: Aa3M54oOiy0Xb9byJ4GnLmLVAGX0zZs532S4YF-qu8PkH2-hvFCAKaBBEAvm3HY
Message-ID: <CABEgwVNm2LF-xJYCCB6HrDR6-7kn2eSGHLSSrVTSJpt=v+bc3A@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] Bluetooth: qca: add QCA6595 support
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/nmmXluhZQDv
 3v9cNcwL3baUAcn+zl6Z6bIqnlspKa/WUSXSZOVjflrTyM/de7/s+x5itTp0AnGh41cO+ylWRuU
 unVyrEZKxw0/eLAAn9JVBU68eLlsE9peXZg9lrx95zvZ7B6brxqAzdI68TKxttAqHeqiyoUDBy0
 UDxZWmpmuBUhntXptDIM77eoAN6g0NWtvomHy766ZWRzvDFmlyc6kuTs3116TNmkWriB1utN6uj
 sj+hyr4wcXZgRSBk9N2tp1L7/PDUFtnPX68geyDcTY8LZFOmwTgTcNppQzI3n+R7+GwIC07CuIF
 MycpG4kq2G3SotVbWYuo1GHjtxRFNcNiIBYYcFvu0A1jp1uBXBM5a8G/CooDSTcBgaJMSyiISJ0
 Qg48g7zavltSiGIuLFSE7IbQZmcQC9PwgY7V2YFPUr2oX1seJ23AArRbskJwSoUscnY99s3o9xF
 wQhCkLwgYj2stAh7MUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX+reu50saN0jw
 08ks3YyYsD2noLklZV/5OWJigYN4vr5ec/009b1p34uK+CU8H9lC2al8Hs7q4NsO113GzDMQrsM
 5oevYvgSDoFLMheniuA/OrzbrYX347I=
X-Proofpoint-GUID: 9Zj8CJ7Y4V3fVbVF1AolHEVAV_RjTTBM
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2ced52 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=LoyTDu7J0RRH--95-vAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 9Zj8CJ7Y4V3fVbVF1AolHEVAV_RjTTBM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039

QCA6595 intentionally omits qca_disable_soc_logging(). SoC diagnostic
logging for QCA6595 is dynamically controlled by the NVM configuration
rather than being hardcoded in the driver.


On Thu, Dec 24, 2026 at 5:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] Bluetooth: qca: omit QCA_QCA6595 from
>   qca_disable_soc_logging() switch
> --
>
> commit ecc21d50e9da9479a0a587adbc22b83b175f8b71
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Bluetooth: qca: add QCA6595 support
>
> This commit adds UART Bluetooth support for the Qualcomm QCA6595 (Genoa)
> controller in btqca and hci_qca, including its firmware naming, power
> sequencing handling, and device tree match entry.
>
> > diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> > index 2b186de8f64da..7cc55852002a2 100644
> > --- a/drivers/bluetooth/btqca.c
> > +++ b/drivers/bluetooth/btqca.c
>
> [ ... ]
>
> > @@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t ba=
udrate,
> >       case QCA_WCN3991:
> >       case QCA_WCN6750:
> >       case QCA_QCA2066:
> > +     case QCA_QCA6595:
> >       case QCA_WCN6855:
> >       case QCA_WCN7850:
> >               /* get fw build info */
>
> [Severity: Medium]
> Should QCA_QCA6595 also be added to the qca_disable_soc_logging() switch
> earlier in qca_uart_setup()?
>
> Every other post-WCN3991 SoC disables SoC logging after NVM download.  If
> QCA6595 firmware enables diagnostic logging by default, leaving it on
> causes unsolicited debug ACL packets on QCA_DEBUG_HANDLE over UART,
> waking HCI_IBS and adding avoidable RX overhead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D2
