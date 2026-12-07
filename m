Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621602;
	b=Sl0aL8CoOUt3f/IZ61FDKArSFLkIKd2jWo5hTNZaFZ4X5Ad8Q3YJbKjx+zMoG/SJzNO9
	 gRls/lUniKbz4ZBC4fgVitOCQRzHdZeA5lN67tzcmVUfD4vZb68aJ4jZADKUBDZKIdtXC
	 2XSGyG9pqlG+TKU9ple7gwV0rRzAuntOG6BQP48j5Lc5YnmqQ0fCtNYQCBreWZNivB3T1
	 UOLCl3puoyq1RTkkvINdOSYukh0hd4yI0PQ5RWnysrQR7nQCCl6vFihF9GTefTO2Ay3yG
	 v5WUnTXjJbRD89gmSox8Ij/Wmm0X3+otk/ecJA/oVGcCmiIBAGZh4D8KJNjFzzdIlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ebs48EDlQtVWDuHNEnihIr33Qq5JecFRdr6auPV/sjY=;
	b=ANDU2tj/pbIQkKWz8AsJyCtPtHOz6CichmDVenpvNIoMFo8JOOfI8MwGrV6LOeC4WF5n
	 39Nw8ECR1KP+pYg+rQYQJqeQ5WJ0d+yX7+dPmDfTofEaOwFTr0/7jZNksn185ir1ZkXIV
	 r8IChRbLs5lSL1UegeoTSsyABzGvvezT5gzK1cmjML7aKoEl0FTIeIWb+lRIG5iKkf61Q
	 frA5q+FgbYz78TnPfF97TAfXkYgeDqAJJQMuBPvchztl+ZIKt6YnC9RDdQaTVUShvPnXL
	 ZlrynJ6/zvXYxsYnshiewcZXnmPIoT6M3k7DnyzFNAO8PFzjH5etlv58tiXp/hd1L5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCi8y678;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181B960A381B
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCi8y678
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11D21F00A13;
	Mon,  7 Dec 2026 05:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621601;
	bh=Ebs48EDlQtVWDuHNEnihIr33Qq5JecFRdr6auPV/sjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LCi8y678rbTrqeHEp1WGhxG/q/fUqqYnDoWZ3D/vBaze/xj77uFu3cOCLiqWdf8sP
	 1IOA76xqGkHQZ1mf7c3DwzARikMB2fNR28+V5u0eNyuheS38X1NC5ZbxufIREYamQK
	 maL4LEu0eXfQX+85YB79d3HmomZAqFCrCd/dhp57gmamPlhye3hpVp190uq476f855
	 gPc1tOfcmlf6tHCVCDXWBqUcWNKd7iSuNd4jWvLhR5DMgRMVnErF18khIZ9fbmv8nt
	 TZt0r90AH3qbz/VOPxmH7hMHn8UKmLWZ22rFXux14j1n8XFdhqGV90XOoMo1jN/yxw
	 9KLEt/alrAplg==
Message-ID: <sashiko-outbox-253367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:33:21 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: qcom,wcn7850-bt: fake fallback with mandatory
  firmware-name
- [Medium] dt-bindings: qcom,wcn7850-bt: redundant qca/ prefix in
  example firmware-name
- [Medium] dt-bindings: qcom,wcn7850-bt: missing minItems 2 for WCN7861
  firmware-name
--

commit 1fe1c0a686cf73173c0d85eb37b25320811c0a3b
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback

This commit adds the qcom,wcn7861-bt compatible as a fallback to
qcom,wcn7850-bt, makes firmware-name required for it, and updates the
example node.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.=
yaml
> index 8108ef83e99b9..2147ef2ae8186 100644
> --- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml

[ ... ]

> @@ -13,8 +13,14 @@ maintainers:
> =20
>  properties:
>    compatible:
> -    enum:
> -      - qcom,wcn7850-bt
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qcom,wcn7861-bt
> +          - const: qcom,wcn7850-bt
> +
> +      - enum:
> +          - qcom,wcn7850-bt

[Severity: Medium]
Should qcom,wcn7861-bt be a standalone compatible instead of falling back
to qcom,wcn7850-bt?

Software binding to qcom,wcn7850-bt cannot operate WCN7861 without
overriding the default WCN7850 firmware, which goes against
Documentation/devicetree/bindings/writing-bindings.rst (no fake fallbacks
and no properties added to avoid matching a specific compatible).

This locks every WCN7861 DTS into carrying firmware-name in the DT ABI,
and older kernels without two-entry firmware-name support would bind via
the fallback and load WCN7850 rampatch firmware onto WCN7861.  Listing
qcom,wcn7861-bt directly in enum and matching it in hci_qca avoids this.

[ ... ]

> @@ -73,6 +79,14 @@ allOf:
>    - $ref: bluetooth-controller.yaml#
>    - $ref: qcom,bluetooth-common.yaml
>    - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,wcn7861-bt
> +    then:
> +      required:
> +        - firmware-name

[Severity: Medium]
Does this if/then block still allow a single-entry firmware-name for
qcom,wcn7861-bt?

qcom,bluetooth-common.yaml defines firmware-name with minItems: 1, so a
node supplying only the NVM filename passes validation.  qca_serdev_probe()
then leaves qcadev->firmware_name[1] NULL, and qca_uart_setup() falls
back to the WCN7850 default rampatch qca/hmtbtfw%02x.tlv.

If mandatory firmware-name is kept, the then block should also constrain
firmware-name to minItems: 2.

[ ... ]

> @@ -80,8 +94,9 @@ examples:
>    - |
>      serial {
>          bluetooth {
> -            compatible =3D "qcom,wcn7850-bt";
> +            compatible =3D "qcom,wcn7861-bt", "qcom,wcn7850-bt";
> =20
> +            firmware-name =3D "qca/nvm.bin", "qca/rampatch.bin";

[Severity: Medium]
Will the leading qca/ prefix in firmware-name cause request_firmware() to
look for doubled qca/qca/ paths?

qca_uart_setup() in drivers/bluetooth/btqca.c unconditionally formats
both firmware-name entries with "qca/%s", so a board DTS following this
example would request qca/qca/rampatch.bin and qca/qca/nvm.bin and fail
Bluetooth initialization with -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207052222.2113=
49-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
