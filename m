Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165392;
	b=thWAxSSKx8BInLUUu4UcKANRpXwTApA3dcW6e44eP1WEMQFFi8gGWjWkjBzBX6yy+i1b
	 2b4AcRH1wrfw5i7cv98zvVnXthGntYgYYe7D1h5C0MG79rLVV2SAZnSrv7OpQKx/61W8f
	 tme9LGKx0EEl/Q2EJYAQcg6IHbzUt1h4YXzwk9BdRQEpbdT+ztU4163fSlu3+K8kiuHEd
	 EFCRlRzK+NSx+8drjf4n5MqK+osdV0p7p1Yp672y81n6ZycUuy9dt6Ov8ub7xI4BZhUoO
	 PrloZN9yyFw3mg5S5k7q+SEbMqjPJl9lD6Cr/orvcr7Jfudox7Ql4uDVoHoNEJuqqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YqB4n8m18zv5RD+RfuoPU85MRFdsnIFj+izS69pCTx4=;
	b=ca6c+fSp49kagno9wmVL1VSBMjqFSFbi6r4zJ5eMdZs5AhLMD5WC9I3kZPISWBfqsel6
	 csoX0PqIRNVgkGxWjkZO4ij0+R7gTb+9kIJzvqkjDhOWFEEB2rwCVgGQGmGWG2n0Vzv+Q
	 uExG4GSGWXaTYcFE+4xClHwBVidSllQE/vCqNOJ1tRP4JCFNaNy8mJ3rvJklWkif1j3ID
	 LwaCTBl7rkxTlaeU/wuK5Pa3yqe7y22nLW25449KZN6Ot3LQ2fy6Sgd1A5Vzu/Mr3Kfuc
	 FfSdUqpg3O6rNQ309H4BKfQmL32PxhAHzKFwM1IbKWdZ84wPSbeocaaKZaUGVCa/zHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR6GVI7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F327606A690;
	Fri, 25 Dec 2026 02:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR6GVI7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DDC1F000D9;
	Fri, 25 Dec 2026 02:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798165392;
	bh=YqB4n8m18zv5RD+RfuoPU85MRFdsnIFj+izS69pCTx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PR6GVI7eX62LcmprZb4UMRFLjJe0njxezLMMtnAFjbQQMKCac+why2hkKlqWjcZtD
	 YA2GlR3618F6cMad22ugcWDGRq4Jl3G5C6iSuEc0901LH+JevG//JHTyFetH7FFTrD
	 GS0/2HBz5GuqWG5JCAyxDZBucOc3YNwnGl6+scyYuc+hLl/LGjkAc7OYvzcSAth/4g
	 UM1Stpg2fimGn6lkuwSqEbfNp4CQppdfqw9WYbNA0bU5S954pSOTFMR9jboR4QP1Bp
	 MO0ZU8aEdOv8xDP9szff7qKkyIlKwPD3H1eNabM/G2yjwddo0pm1AgVfoBlI/tatxa
	 /b4KR5zt8sZgw==
Message-ID: <sashiko-outbox-287854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:23:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: qca: omit QCA_QCA6595 from
  qca_disable_soc_logging() switch
--

commit f9ae82459ae144cd159f3bd0719afb1e91b63a80
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: qca: add QCA6595 support

This commit adds support for the Qualcomm QCA6595 UART Bluetooth controller,
including firmware and NVM file naming, power sequencing, and UART speed
setup.

> diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> index 2b186de8f64da..7cc55852002a2 100644
> --- a/drivers/bluetooth/btqca.c
> +++ b/drivers/bluetooth/btqca.c

[ ... ]

> @@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baud=
rate,
>  	case QCA_WCN3991:
>  	case QCA_WCN6750:
>  	case QCA_QCA2066:
> +	case QCA_QCA6595:
>  	case QCA_WCN6855:
>  	case QCA_WCN7850:
>  		/* get fw build info */

[Severity: Medium]
Should QCA_QCA6595 also be added to the qca_disable_soc_logging() switch
earlier in qca_uart_setup()?

Every other post-WCN3991 SoC disables SoC logging after NVM download, and
WCN3950 and WCN3990 were added in d97b618b6675 ("Bluetooth: qca: Disable SoC
debug logging for WCN3950") and e5fa2c49737f ("Bluetooth: qca: Disable SoC
debug logging for WCN3990").

Without this, controllers with logging enabled by default emit unsolicited
debug ACL packets on QCA_DEBUG_HANDLE (0x2EDC) via qca_recv_acl_data() ->
hci_recv_diag(), causing recurring UART RX interrupts and HCI_IBS wakeups.

If QCA6595 intentionally omits qca_disable_soc_logging() because logging is
controlled by NVM configuration, as mentioned in the v4 discussion, a brief
comment in qca_uart_setup() or note in the commit message would document
that divergence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-qca6595-bt=
-support-v5-0-e46f548b0d61@oss.qualcomm.com?part=3D2
